From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: generate apple packages preparing for update macos sdk
Date: Wed, 20 Jan 2021 01:46:55 +0000
Message-ID: <108590.rc560618441@nixpkgs.nixlore.dev>
In-Reply-To: <108590.patch.9d5cece352e8@nixpkgs.nixlore.dev>
References: <108590@nixpkgs.nixlore.dev> <108590.patch.9d5cece352e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108590#discussion_r560618441
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -135,35 +138,47 @@ let
> [...]
> +  } // attrs // {
> +    meta = (with lib; {
> +      platforms = platforms.darwin;
> +      license = licenses.apsl20;
> +    }) // (attrs.meta or {});
> +  });
> +
> +  applePackage_ = namePath: version: sdkName: sha256: let

```suggestion
  applePackage' = namePath: version: sdkName: sha256: let
```
