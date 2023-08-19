From: "zeronobody0" <42700650+zeronobody0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] respect readlineSupport flag in rc shell
Date: Sat, 19 Aug 2023 21:32:34 +0000
Message-ID: <250257.patch.a06b48a02944@nixpkgs.nixlore.dev>
In-Reply-To: <250257@nixpkgs.nixlore.dev>
References: <250257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250257/commits/a06b48a02944b95f9c0ea75f41746c66a0374aa4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/rc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/shells/rc/default.nix b/pkgs/shells/rc/default.nix
index 2366478f79d8..993ca39d3bfc 100644
--- a/pkgs/shells/rc/default.nix
+++ b/pkgs/shells/rc/default.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=${placeholder "out"}"
     "MANPREFIX=${placeholder "man"}/share/man"
     "CPPFLAGS=\"-DSIGCLD=SIGCHLD\""
+  ++ lib.optionals readlineSupport [
     "EDIT=readline"
   ];
 
