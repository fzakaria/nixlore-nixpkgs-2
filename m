From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support `finalAttrs` style
Date: Wed, 12 Apr 2023 08:50:52 +0000
Message-ID: <194475.rc1163825309@nixpkgs.nixlore.dev>
In-Reply-To: <194475.patch.48e9de7c8302@nixpkgs.nixlore.dev>
References: <194475@nixpkgs.nixlore.dev> <194475.patch.48e9de7c8302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194475#discussion_r1163825309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/difftastic/default.nix b/pkgs/tools/text/difftastic/default.nix
> @@ -14,14 +13,14 @@ let
> [...]
>    pname = "difftastic";
>    version = "0.46.0";
>  
>    src = fetchFromGitHub {
>      owner = "wilfred";
> -    repo = pname;
> -    rev = version;
> +    repo = finalAttrs.pname;

```suggestion
    repo = "difftastic";
```
this is a bit problematic because if someone appends something to pname like ``-unwrapped`` than the download link silently breaks because of FODs.
