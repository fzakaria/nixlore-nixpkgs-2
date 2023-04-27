From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: fix build on darwin
Date: Thu, 27 Apr 2023 23:52:42 +0000
Message-ID: <228614.rc1179806129@nixpkgs.nixlore.dev>
In-Reply-To: <228614.patch.652d267da649@nixpkgs.nixlore.dev>
References: <228614@nixpkgs.nixlore.dev> <228614.patch.652d267da649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228614#discussion_r1179806129
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
> @@ -166,6 +166,11 @@ in stdenv.mkDerivation rec {
>        cp ${vimPlugins.vim-nix.src}/syntax/nix.vim runtime/syntax/nix.vim
>      '';
>  
> +  # error: '__declspec' attributes are not enabled; use '-fdeclspec' or '-fms-extensions' to enable support for __declspec attributes
> +  env = lib.optionalAttrs stdenv.isDarwin {
> +    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-fdeclspec";

```suggestion
    NIX_CFLAGS_COMPILE = "-fdeclspec";
```
