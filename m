From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: enable structured attributes
Date: Wed, 19 Jul 2023 00:19:44 +0000
Message-ID: <237425.rc1267411247@nixpkgs.nixlore.dev>
In-Reply-To: <237425.rc1267409932@nixpkgs.nixlore.dev>
References: <237425@nixpkgs.nixlore.dev> <237425.rc1267409932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237425#discussion_r1267411247
X-GitHub-Login: teto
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

I mean I ran those commands on master first, to make sure they worked there before running them on my changes. I could not make any cross compilation work on master so I can't test this PR (haven't even tried).
