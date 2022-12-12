From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: use stripped-down python27
Date: Mon, 12 Dec 2022 23:52:40 +0000
Message-ID: <205815.rc1046526354@nixpkgs.nixlore.dev>
In-Reply-To: <205815.patch.2e943fc06003@nixpkgs.nixlore.dev>
References: <205815@nixpkgs.nixlore.dev> <205815.patch.2e943fc06003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205815#discussion_r1046526354
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -318,6 +322,16 @@ in with passthru; stdenv.mkDerivation ({
>      postFixup = ''
>        # Include a sitecustomize.py file. Note it causes an error when it's in postInstall with 2.7.
>        cp ${../../sitecustomize.py} $out/${sitePackages}/sitecustomize.py
> +    ''+ optionalString strip2to3 ''

```suggestion
    '' + optionalString strip2to3 ''
```
