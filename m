From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git: gettext as input only needed if withGettext
Date: Mon, 07 Dec 2026 09:01:53 +0000
Message-ID: <598661.patch.a72bd05fd22e@nixpkgs.nixlore.dev>
In-Reply-To: <598661@nixpkgs.nixlore.dev>
References: <598661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598661/commits/a72bd05fd22ed1df3543b98ef2c3344500619ec5
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're building a git package with `withGettext = false`, exclude
gettext from `nativeBuildInputs` as well as the other places that mark
it as conditional.
---
 pkgs/by-name/gi/git/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 81c273c86107..9db4bb5311d1 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -165,11 +165,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     deterministic-host-uname
-    gettext
     perlPackages.perl
     makeWrapper
     pkg-config
   ]
+  ++ lib.optional withGettext gettext
   ++ lib.optionals withManual [
     asciidoc
     texinfo
