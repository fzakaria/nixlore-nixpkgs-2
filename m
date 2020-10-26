From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sequoia: 0.19.0 -> 0.20.0
Date: Mon, 26 Oct 2020 15:53:45 +0000
Message-ID: <101753.c716641372@nixpkgs.nixlore.dev>
In-Reply-To: <101753@nixpkgs.nixlore.dev>
References: <101753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101753#issuecomment-716641372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This diff fixes building on darwin for me:

```
diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
index a54433b92c93..42edff5ca49e 100644
--- a/pkgs/tools/security/sequoia/default.nix
+++ b/pkgs/tools/security/sequoia/default.nix
@@ -62,6 +62,7 @@ rustPlatform.buildRustPackage rec {

   makeFlags = [
     "PREFIX=${placeholder "out"}"
+    "INSTALL=install"
   ];

   buildFlags = [
@@ -100,6 +101,5 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://sequoia-pgp.org/";
     license = licenses.gpl3;
     maintainers = with maintainers; [ minijackson doronbehar ];
-    broken = stdenv.targetPlatform.isDarwin;
   };
 }
```
