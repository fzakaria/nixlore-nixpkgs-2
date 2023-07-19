From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: enable structured attributes
Date: Wed, 19 Jul 2023 00:47:59 +0000
Message-ID: <237425.rc1267422223@nixpkgs.nixlore.dev>
In-Reply-To: <237425.rc1267409932@nixpkgs.nixlore.dev>
References: <237425@nixpkgs.nixlore.dev> <237425.rc1267409932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237425#discussion_r1267422223
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -68,28 +71,34 @@ let
> [...]
> +  stdenv.mkDerivation (finalAttrs: {
>        name = "neovim-${lib.getVersion neovim}${extraName}";
> +
> +      __structuredAttrs = true;
> +      unpackPhase = ":";
> +      inherit viAlias vimAlias withNodeJs withPython3;
> +      inherit providerLuaRc packpathDirs;
> +

Yep, neovim-unwrapped cross-compilation is broken but i have found a fix. you can go ahead with the changes i suggested
