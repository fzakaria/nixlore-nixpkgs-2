From: "Rampoina" <rampoina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] setbfree: fix font patch It was being built without UI because the patch was applying to the wrong file
Date: Sat, 25 Mar 2023 13:46:15 +0000
Message-ID: <223070.patch.0798585e075f@nixpkgs.nixlore.dev>
In-Reply-To: <223070@nixpkgs.nixlore.dev>
References: <223070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223070/commits/0798585e075fa789c7a0f3f52d6d6c8b85ddcbc3
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/setbfree/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/setbfree/default.nix b/pkgs/applications/audio/setbfree/default.nix
index 7cad39b63ea7..0d8ff0f2422b 100644
--- a/pkgs/applications/audio/setbfree/default.nix
+++ b/pkgs/applications/audio/setbfree/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation  rec {
   postPatch = ''
     sed 's#/usr/local#$(out)#g' -i common.mak
     sed 's#/usr/share/fonts/truetype/ttf-bitstream-vera#${ttf_bitstream_vera}/share/fonts/truetype#g' \
-      -i b_synth/Makefile
+      -i common.mak
   '';
 
   nativeBuildInputs = [ pkg-config ];
