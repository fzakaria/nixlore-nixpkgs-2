From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/fish: add shellAbbrs config
Date: Wed, 14 Apr 2021 19:50:02 +0000
Message-ID: <118828.rc613542697@nixpkgs.nixlore.dev>
In-Reply-To: <118828.patch.54668c575c59@nixpkgs.nixlore.dev>
References: <118828@nixpkgs.nixlore.dev> <118828.patch.54668c575c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118828#discussion_r613542697
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
> @@ -205,6 +217,11 @@ in
>          # if we haven't sourced the interactive config, do it
>          status --is-interactive; and not set -q __fish_nixos_interactive_config_sourced
>          and begin
> +          ${concatStringsSep "\n" (

Could we make this `${fishAbbrs}` and define `fishAbbrs` above (like `fishAliases` is)?
