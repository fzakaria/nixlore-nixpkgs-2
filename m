From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu-beta: mark as compatible with aarch64
Date: Tue, 24 May 2022 08:24:31 +0000
Message-ID: <174251.patch.c888cdbccae9@nixpkgs.nixlore.dev>
In-Reply-To: <174251@nixpkgs.nixlore.dev>
References: <174251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174251/commits/c888cdbccae9326e0dc8504a57bf6aac1c4886f7
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While aarch64-darwin is officially supported by upstream,
Darwin build is still broken.
---
 pkgs/applications/emulators/dolphin-emu/master.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/dolphin-emu/master.nix b/pkgs/applications/emulators/dolphin-emu/master.nix
index 8780975a84ad..ad71e598f9bd 100644
--- a/pkgs/applications/emulators/dolphin-emu/master.nix
+++ b/pkgs/applications/emulators/dolphin-emu/master.nix
@@ -84,6 +84,6 @@ stdenv.mkDerivation rec {
     # x86_32 is an unsupported platform.
     # Enable generic build if you really want a JIT-less binary.
     broken = stdenv.isDarwin;
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-linux" "aarch64-darwin" ];
   };
 }
