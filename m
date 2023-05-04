From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperless-ngx: 1.14.2 -> 1.14.4
Date: Thu, 04 May 2023 19:04:52 +0000
Message-ID: <229923.rc1185409918@nixpkgs.nixlore.dev>
In-Reply-To: <229923.patch.af599f5b8ef0@nixpkgs.nixlore.dev>
References: <229923@nixpkgs.nixlore.dev> <229923.patch.af599f5b8ef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229923#discussion_r1185409918
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
> @@ -82,7 +82,7 @@ let
>      pname = "paperless-ngx-frontend";
>      inherit version src;
>  
> -    npmDepsHash = "sha256-wUlybMxnXLNmeu2z+RFFOHVEhH12XD3ZfMo5K+HSBpY=";
> +    npmDepsHash = "sha256-XTk4DpQAU/rI2XoUvLm0KVjuXFWdz2wb2EAg8EBVEdU=";
>  
>      nativeBuildInputs = [

GitHub won't let me post a suggestion for those lines, because this PR didn't touch them...

Good ol' patch:
```patch
diff --git a/pkgs/applications/office/paperless-ngx/default.nix b/pkgs/applications/office/paperless-ngx/default.nix
index a60f926278e..c73bf3c6106 100644
--- a/pkgs/applications/office/paperless-ngx/default.nix
+++ b/pkgs/applications/office/paperless-ngx/default.nix
@@ -14,6 +14,8 @@
 , unpaper
 , poppler_utils
 , liberation_ttf
+, stdenv
+, xcbuild
 }:
 
 let
@@ -86,7 +88,7 @@ let
 
     nativeBuildInputs = [
       python3
-    ];
+    ] ++ lib.optional stdenv.isDarwin xcbuild.xcrun;
 
     postPatch = ''
       cd src-ui
```

I have no way to test this, but it might fix the frontend build on `darwin` (see ci checks/ofborg)
