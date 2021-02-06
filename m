From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.h3: 3.7.0 -> 3.7.1
Date: Sat, 06 Feb 2021 15:55:45 +0000
Message-ID: <112091.rc571451284@nixpkgs.nixlore.dev>
In-Reply-To: <112091.patch.6e2bb9cac9dc@nixpkgs.nixlore.dev>
References: <112091@nixpkgs.nixlore.dev> <112091.patch.6e2bb9cac9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112091#discussion_r571451284
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/h3/default.nix b/pkgs/development/python-modules/h3/default.nix
> @@ -1,35 +1,69 @@
> [...]
> +  prePatch =
> +    let
> +      cmakeCommands = ''
> +        include_directories(${h3}/include/h3)
> +        link_directories(${h3}/lib)
> +      '';
> +    in ''
> +      rm -rf src/h3lib

```suggestion
      rm -r src/h3lib
```
