From: "tylerjl" <tylerjl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpcbind service fails breaking some tests
Date: Mon, 21 Nov 2022 03:17:32 +0000
Message-ID: <175339.c1321400667@nixpkgs.nixlore.dev>
In-Reply-To: <175339@nixpkgs.nixlore.dev>
References: <175339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175339#issuecomment-1321400667
X-GitHub-Login: tylerjl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, @7c6f434c! I started down this path looking for an updated Glusterfs package, then found the paused PR, which linked here. Fortunately, I think I know the root cause.

As you noted, the `glusterd` failure is due to a dependency failure on `rpcbind` - the error message in journald is:

> Nov 21 00:45:19 server1 rpcbind[475]: rpcbind: /var/run/rpcbind.lock: No such file or directory

This was sort of confusing, but I found [this Fedora issue](https://bugzilla.redhat.com/show_bug.cgi?id=1401561#c38) that led me to `systemd-tmpfiles`. The NixOS `/etc/tmpfiles.d/var.conf` config includes:

    L /var/run - - - - ../run

So my suspicion is that `rpcbind` starts before `systemd-tmpfiles-setup.service` and can't check for the lockfile. Since there's no `var-run.mount` unit, which was my first guess, I've instead been adding `wants` and `after` tied to `systemd-tmpfiles-setup.service`, which makes the tests pass. The diff that makes this work is:

```patch
diff --git a/nixos/tests/glusterfs.nix b/nixos/tests/glusterfs.nix
index ef09264a021..2023a51435d 100644
--- a/nixos/tests/glusterfs.nix
+++ b/nixos/tests/glusterfs.nix
@@ -15,6 +15,11 @@ let
     networking.firewall.enable = false;
     services.glusterfs.enable = true;
 
+    systemd.services.rpcbind = {
+      wants = [ "systemd-tmpfiles-setup.service" ];
+      after = [ "systemd-tmpfiles-setup.service" ];
+    };
+
     # create a mount point for the volume
     boot.initrd.postDeviceCommands = ''
       ${pkgs.e2fsprogs}/bin/mkfs.ext4 -L data /dev/vdb
```

Obviously we should probably make this fix in NixOS proper, but I want to double-check with you that such a wider-impact change is safe to make. The proposed _global_ fix for NixOS would be:

```patch
diff --git a/nixos/modules/services/networking/rpcbind.nix b/nixos/modules/services/networking/rpcbind.nix
index aa04214debb..d0c392d055b 100644
--- a/nixos/modules/services/networking/rpcbind.nix
+++ b/nixos/modules/services/networking/rpcbind.nix
@@ -35,6 +35,8 @@ with lib;
 
     systemd.services.rpcbind = {
       wantedBy = [ "multi-user.target" ];
+      wants = [ "systemd-tmpfiles-setup.service" ];
+      after = [ "systemd-tmpfiles-setup.service" ];
     };
 
     users.users.rpc = {
```

@7c6f434c thoughts/feedback? I can PR the fix if this all sounds right.
