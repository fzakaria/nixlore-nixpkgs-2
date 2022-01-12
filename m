From: "David Baynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anystyle-cli: fix PATH in wrapper
Date: Wed, 12 Jan 2022 11:01:55 +0000
Message-ID: <154744.patch.b6080f1e5795@nixpkgs.nixlore.dev>
In-Reply-To: <154744@nixpkgs.nixlore.dev>
References: <154744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154744/commits/b6080f1e5795c0086508a1e20c4d8ae61d90e36f
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a syntax error in the `--prefix` argument to `wrapProgram`.
The arguments are ENV SEP VAL.
---
 pkgs/tools/misc/anystyle-cli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/anystyle-cli/default.nix b/pkgs/tools/misc/anystyle-cli/default.nix
index 7a437cafc281..379ed14f8ef6 100644
--- a/pkgs/tools/misc/anystyle-cli/default.nix
+++ b/pkgs/tools/misc/anystyle-cli/default.nix
@@ -30,7 +30,7 @@ buildRubyGem rec {
   propagatedBuildInputs = [ deps ];
 
   preFixup = ''
-    wrapProgram $out/bin/anystyle --prefix PATH ${poppler_utils}/bin
+    wrapProgram $out/bin/anystyle --prefix PATH : ${poppler_utils}/bin
   '';
 
   meta = with lib; {
