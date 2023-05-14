From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimal-bootstrap.kaem-minimal: remove kaem-minimal as unused
Date: Sun, 14 May 2023 03:24:21 +0000
Message-ID: <231779.patch.2f059e993d20@nixpkgs.nixlore.dev>
In-Reply-To: <231779@nixpkgs.nixlore.dev>
References: <231779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231779/commits/2f059e993d20390d2f202cb6b45a722b4905ee73
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../stage0-posix/default.nix                  |  1 -
 .../stage0-posix/kaem/minimal.nix             | 24 -------------------
 2 files changed, 25 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
index 650644f6ef02..81ad0d4b5982 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
@@ -10,7 +10,6 @@ lib.makeScope newScope (self: with self; {
   hex0 = callPackage ./hex0.nix { };
 
   kaem = callPackage ./kaem { };
-  kaem-minimal = callPackage ./kaem/minimal.nix { };
 
   inherit (callPackage ./stage0-posix-x86.nix { }) blood-elf-0 hex2 kaem-unwrapped M1 M2;
 
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix
deleted file mode 100644
index 2fa1cefd7227..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib
-, derivationWithMeta
-, src
-, hex0
-, version
-}:
-derivationWithMeta {
-  inherit version;
-  pname = "kaem-minimal";
-  builder = hex0;
-  args = [
-    "${src}/bootstrap-seeds/POSIX/x86/kaem-minimal.hex0"
-    (placeholder "out")
-  ];
-
-  meta = with lib; {
-    description = "First stage minimal scriptable build tool for bootstrapping";
-    homepage = "https://github.com/oriansj/stage0-posix";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ emilytrau ];
-    platforms = [ "i686-linux" ];
-  };
-}
-
