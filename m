From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/uwufetch/default.nix
Date: Mon, 18 Oct 2021 19:06:09 +0000
Message-ID: <142123.patch.a2cd9adfe700@nixpkgs.nixlore.dev>
In-Reply-To: <142123@nixpkgs.nixlore.dev>
References: <142123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142123/commits/a2cd9adfe700929e3acabf7d417411eba8293bd5
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/uwufetch/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/uwufetch/default.nix b/pkgs/tools/misc/uwufetch/default.nix
index 1791e5924158..4bb4f9446716 100644
--- a/pkgs/tools/misc/uwufetch/default.nix
+++ b/pkgs/tools/misc/uwufetch/default.nix
@@ -34,7 +34,8 @@ stdenv.mkDerivation rec {
   '';
 
   postFixup = ''
-    wrapProgram $out/bin/uwufetch --prefix PATH ":" ${viu}/bin
+    wrapProgram $out/bin/uwufetch \
+    	--prefix PATH ":" ${lib.makeBinPath [ viu ]}
   '';
 
   meta = with lib; {
