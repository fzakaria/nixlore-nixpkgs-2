From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bat: Add test
Date: Tue, 17 Nov 2020 18:16:19 +0000
Message-ID: <104072.patch.de6eb0eb00d8@nixpkgs.nixlore.dev>
In-Reply-To: <104072@nixpkgs.nixlore.dev>
References: <104072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104072/commits/de6eb0eb00d81d910b7a8726aa1df6ff79ca62ce
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix       |  1 +
 nixos/tests/bat.nix             | 18 ++++++++++++++++++
 pkgs/tools/misc/bat/default.nix |  4 +++-
 3 files changed, 22 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/bat.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 640cc84c8032..67ee984315cd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -29,6 +29,7 @@ in
   avahi = handleTest ./avahi.nix {};
   avahi-with-resolved = handleTest ./avahi.nix { networkd = true; };
   babeld = handleTest ./babeld.nix {};
+  bat = handleTest ./bat.nix {};
   bazarr = handleTest ./bazarr.nix {};
   bcachefs = handleTestOn ["x86_64-linux"] ./bcachefs.nix {}; # linux-4.18.2018.10.12 is unsupported on aarch64
   beanstalkd = handleTest ./beanstalkd.nix {};
diff --git a/nixos/tests/bat.nix b/nixos/tests/bat.nix
new file mode 100644
index 000000000000..eb5aa2513b6e
--- /dev/null
+++ b/nixos/tests/bat.nix
@@ -0,0 +1,18 @@
+import ./make-test-python.nix ({ pkgs, ...} : {
+  name = "bat";
+  meta = with pkgs.stdenv.lib.maintainers; {
+    maintainers = [ nequissimus ];
+  };
+
+  machine = { pkgs, ... }:
+    {
+      environment.systemPackages = [ pkgs.bat ];
+    };
+
+  testScript =
+    ''
+      machine.succeed("echo 'Foobar\n\n\n42' > /tmp/foo")
+      assert "Foobar" in machine.succeed("bat -p /tmp/foo")
+      assert "42" in machine.succeed("bat -p /tmp/foo -r 4:4")
+    '';
+})
diff --git a/pkgs/tools/misc/bat/default.nix b/pkgs/tools/misc/bat/default.nix
index eb65a759490c..dc265dd6df0a 100644
--- a/pkgs/tools/misc/bat/default.nix
+++ b/pkgs/tools/misc/bat/default.nix
@@ -1,6 +1,6 @@
 { stdenv, rustPlatform, fetchFromGitHub, pkg-config, less, Security, libiconv
 , installShellFiles, makeWrapper, writeScript, common-updater-scripts, git
-, nixfmt, nix, coreutils, gnused, gnugrep, gawk }:
+, nixfmt, nix, coreutils, gnused, gnugrep, gawk, nixosTests }:
 
 rustPlatform.buildRustPackage rec {
   pname = "bat";
@@ -32,6 +32,8 @@ rustPlatform.buildRustPackage rec {
   '';
 
   passthru = {
+    tests = { inherit (nixosTests) bat; };
+
     updateScript = writeScript "update.sh" ''
       #!${stdenv.shell}
       set -o errexit
