From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: override jsonschema
Date: Tue, 15 Feb 2022 07:04:01 +0000
Message-ID: <160003.rc806502135@nixpkgs.nixlore.dev>
In-Reply-To: <160003.patch.2c4ac5f40257@nixpkgs.nixlore.dev>
References: <160003@nixpkgs.nixlore.dev> <160003.patch.2c4ac5f40257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160003#discussion_r806502135
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -1,8 +1,34 @@
> [...]
>  
> -python3Packages.buildPythonApplication rec {
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +
> +      jsonschema = super.jsonschema.overridePythonAttrs (oldAttrs: rec {
> +        version = "3.2.0";

FlexGet is keeping jsonschema<4 just to maintain python 3.6 compatibility https://github.com/Flexget/Flexget/commit/b8a0f674b9276035acb6504e55df4ab544658c0b.
We are not restricted by that, so we can remove the constrain from requirements.in:
```diff
--- i/pkgs/applications/networking/flexget/default.nix
+++ w/pkgs/applications/networking/flexget/default.nix
@@ -18,7 +18,7 @@ python3Packages.buildPythonApplication rec {
     ln -sf requirements.in requirements.txt
 
     # remove dependency constraints
-    sed 's/==\([0-9]\.\?\)\+//' -i requirements.txt
+    sed 's/[>=]=.*//' -i requirements.txt
 
     # "zxcvbn-python" was renamed to "zxcvbn", and we don't have the former in
     # nixpkgs. See: https://github.com/NixOS/nixpkgs/issues/62110
```
