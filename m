From: "Emily Trau" <me@angus.ws>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/35] minimal-bootstrap.stage0-posix: highlight hex0-seed
Date: Mon, 24 Apr 2023 05:08:23 +0000
Message-ID: <227914.patch.c2fd974d5b28@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914/commits/c2fd974d5b284bc2f0e5d815eb0c80a0d8490b2c
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/stage0-posix/default.nix  | 11 +++++++++++
 .../linux/minimal-bootstrap/stage0-posix/hex0.nix     |  3 ++-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
index 20b12e052dbb..76f0cc537f85 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
@@ -9,6 +9,17 @@ lib.makeScope newScope (self: with self; {
   version = "unstable-2023-04-24";
   rev = "bdd3ee779adb9f4a299059d09e68dfedecfd4226";
 
+  # This 256 byte seed is the only pre-compiled binary in the bootstrap chain.
+  # While it is included in the stage0-posix source bundle and is synced with
+  # stage0-posix updates, we have split it out into its own derivation to highlight
+  # its unique status as a trusted binary seed.
+  hex0-seed = import <nix/fetchurl.nix> {
+    name = "hex0-seed-${version}";
+    url = "https://github.com/oriansj/bootstrap-seeds/raw/b1263ff14a17835f4d12539226208c426ced4fba/POSIX/x86/hex0-seed";
+    hash = "sha256-QU3RPGy51W7M2xnfFY1IqruKzusrSLU+L190ztN6JW8=";
+    executable = true;
+  };
+
   # Packaged resources required for the first bootstrapping stage.
   # Contains source code and 256-byte hex0 binary seed.
   #
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
index 48b2932cfeba..0d8c3b18b0b9 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
@@ -1,12 +1,13 @@
 { lib
 , derivationWithMeta
+, hex0-seed
 , src
 , version
 }:
 derivationWithMeta {
   inherit version;
   pname = "hex0";
-  builder = "${src}/bootstrap-seeds/POSIX/x86/hex0-seed";
+  builder = hex0-seed;
   args = [
     "${src}/bootstrap-seeds/POSIX/x86/hex0_x86.hex0"
     (placeholder "out")
