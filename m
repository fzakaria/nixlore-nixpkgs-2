From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] freeglut: enable strictDeps
Date: Sun, 13 Dec 2026 20:17:13 +0000
Message-ID: <601995.patch.f25c09316e1c@nixpkgs.nixlore.dev>
In-Reply-To: <601995@nixpkgs.nixlore.dev>
References: <601995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601995/commits/f25c09316e1c9ad1e835302aa7a99092bbdd47cc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freeglut/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freeglut/package.nix b/pkgs/by-name/fr/freeglut/package.nix
index 047ff3810142..64acb5e3c77f 100644
--- a/pkgs/by-name/fr/freeglut/package.nix
+++ b/pkgs/by-name/fr/freeglut/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxxf86vm
     libGLU
   ];
+  strictDeps = true;
 
   cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "-DOPENGL_INCLUDE_DIR=${lib.getInclude libGLX}/include"
