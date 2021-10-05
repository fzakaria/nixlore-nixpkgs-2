From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/79] sudo-nspawn: init
Date: Tue, 05 Oct 2021 19:46:46 +0000
Message-ID: <140669.patch.e12408af98b8@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/e12408af98b8903d295539a68d9d4fe9fd0a18fe
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a slightly modified sudo enabling `--enable-static-sudoers`
which ensures that `sudoers.so` is linked statically into the
executable[1]:

>  --enable-static-sudoers
>        By default, the sudoers plugin is built and installed as a
>        dynamic shared object.  When the --enable-static-sudoers
>        option is specified, the sudoers plugin is compiled directly
>        into the sudo binary.  Unlike --disable-shared, this does
>        not prevent other plugins from being used and the intercept
>        and noexec options will continue to function.

This is necessary here because of user-namespaced `nspawn`-instances:
these have their own UID/GID-range. If a container called `ldap` has
`PrivateUsers=pick` enabled, this may look like this:

    $ ls /var/lib/machines
    drwxr-xr-x 15 vu-ldap-0  vg-ldap-0  15 Mar 11  2021 ldap
    -rw-------  1 root       root        0 Sep 12 16:13 .#ldap.lck
    $ id vu-ldap-0
    uid=1758003200(vu-ldap-0) gid=65534(nogroup) groups=65534(nogroup)

However, this means that bind-mounts (such as `/nix/store`) will be
owned by `nobody:nogroup` which is a problem for `sudo(8)` which expects
`sudoers.so` being owned by `root`.

To work around this, the aforementioned configure-flag will be used to
ensure that this library is statically linked into `bin/sudo` itself. We
cannot do a full static build though since `sudo(8)` still needs to
`dlopen(3)` various other libraries to function properly with PAM.

[1] https://www.sudo.ws/install.html
---
 .../modules/virtualisation/containers-next.nix |  4 ++++
 nixos/tests/containers-next.nix                |  5 +++++
 pkgs/tools/security/sudo/nspawn.nix            | 18 ++++++++++++++++++
 pkgs/top-level/all-packages.nix                |  2 ++
 4 files changed, 29 insertions(+)
 create mode 100644 pkgs/tools/security/sudo/nspawn.nix

diff --git a/nixos/modules/virtualisation/containers-next.nix b/nixos/modules/virtualisation/containers-next.nix
index 5283dc20f0d5..b9aed990dd62 100644
--- a/nixos/modules/virtualisation/containers-next.nix
+++ b/nixos/modules/virtualisation/containers-next.nix
@@ -150,6 +150,10 @@ let
               useDHCP = false;
               useNetworkd = true;
             };
+            # We need a static libsudoers if we bind-mount into a user-namespaced
+            # container since the bind-mounts are owned by `nouser:nogroup` then (including
+            # `/nix/store`) and this doesn't like sudo.
+            security.sudo.package = mkDefault pkgs.sudo-nspawn;
             # FIXME get rid of this hack!
             # On a test-system I experienced that this service was hanging for no reason.
             # After a config-activation in ExecReload which affected larger parts of the OS in the
diff --git a/nixos/tests/containers-next.nix b/nixos/tests/containers-next.nix
index 05100750bf6a..b7f7616a2172 100644
--- a/nixos/tests/containers-next.nix
+++ b/nixos/tests/containers-next.nix
@@ -385,6 +385,11 @@ in {
             "systemd-run -M container0 --pty --quiet /bin/sh --login -c 'test -e /run/host/credentials/snens'"
         )
 
+    with subtest("Proper sudo"):
+        server.succeed(
+            "systemd-run -M container0 --pty --quiet /bin/sh --login -c 'sudo -u root /run/current-system/sw/bin/ls'"
+        )
+
     server.succeed("machinectl poweroff container0")
     server.succeed("machinectl poweroff container1")
     server.succeed("machinectl poweroff publicnet")
diff --git a/pkgs/tools/security/sudo/nspawn.nix b/pkgs/tools/security/sudo/nspawn.nix
new file mode 100644
index 000000000000..e0df86542aa4
--- /dev/null
+++ b/pkgs/tools/security/sudo/nspawn.nix
@@ -0,0 +1,18 @@
+{ sudo, fetchpatch, autoreconfHook, lib }:
+
+sudo.overrideAttrs ({ nativeBuildInputs ? [], configureFlags ? [], patches ? [], meta, ... }: {
+  patches = patches ++ [
+    (fetchpatch {
+      url = "https://github.com/sudo-project/sudo/commit/4b365300a70900f000886729431be93dbbc323b0.patch";
+      sha256 = "sha256-1CB2vBf5FIsDeTBllklcSdCHw59pKtixwGGALlsHScM=";
+    })
+  ];
+  nativeBuildInputs = nativeBuildInputs ++ [ autoreconfHook ];
+  configureFlags = configureFlags ++ [
+    "--enable-static-sudoers"
+  ];
+  meta = meta // {
+    maintainers = meta.maintainers ++ [ lib.maintainers.ma27 ];
+    description = "`sudo(8)`, but with `--enable-static-sudoers`";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7429c13c2cc4..1823fd3852f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9894,6 +9894,8 @@ with pkgs;
 
   sudo = callPackage ../tools/security/sudo { };
 
+  sudo-nspawn = callPackage ../tools/security/sudo/nspawn.nix { };
+
   suidChroot = callPackage ../tools/system/suid-chroot { };
 
   sundtek = callPackage ../misc/drivers/sundtek { };
