From: "Audrey Dutcher" <rhelmot@emotionlabs.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] Add freebsd.rc package
Date: Tue, 12 Sep 2023 18:29:44 +0000
Message-ID: <254801.patch.ba1bf2fd1a72@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801/commits/ba1bf2fd1a7241711f813813549dfff79c04f811
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/default.nix |  1 +
 pkgs/os-specific/bsd/freebsd/rc.nix      | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/rc.nix

diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index f94cdb246f37..dbce42a9cc46 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -96,6 +96,7 @@ lib.makeScope newScope (self: with self; {
   makefs = callPackage ./makefs.nix {};
   librt = callPackage ./librt.nix {};
   init = callPackage ./init.nix {};
+  rc = callPackage ./rc.nix {};
 
   # kernel
   sys = callPackage ./sys.nix {};
diff --git a/pkgs/os-specific/bsd/freebsd/rc.nix b/pkgs/os-specific/bsd/freebsd/rc.nix
new file mode 100644
index 000000000000..147278f1d00d
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/rc.nix
@@ -0,0 +1,19 @@
+{lib, stdenv, mkDerivation, ...}:
+mkDerivation rec {
+  path = "libexec/rc";
+
+  # no idea why but the normal derivation setup refuses to produce output even with the CONF* vars set.
+  # TODO @rhelmot this is hardcoded for freebsd14
+  executableFiles = builtins.map (x: "$BSDSRCDIR/${path}/${x}") [
+    "netstart" "pccard_ether" "rc.resume" "rc.suspend"
+  ];
+  files = builtins.map (x: "$BSDSRCDIR/${path}/${x}") [
+    "rc" "rc.bsdextended" "rc.firewall" "rc.initdiskless"
+    "rc.shutdown" "rc.subr" "network.subr"
+  ];
+
+  installPhase = ''
+    install -m 0644 $(eval echo $files) $out/etc
+    install -m 0755 $(eval echo $executableFiles) $out/etc
+  '';
+}
