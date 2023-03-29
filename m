From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Wed, 29 Mar 2023 00:03:11 +0000
Message-ID: <169116.rc1151268062@nixpkgs.nixlore.dev>
In-Reply-To: <169116.rc1149872155@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.rc1149872155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r1151268062
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-types.nix b/nixos/lib/systemd-types.nix
> @@ -40,7 +40,7 @@ rec {
>        enable = mkEnableOption (lib.mdDoc "copying of this file and symlinking it") // { default = true; };
>  
>        target = mkOption {
> -        type = types.path;
> +        type = types.str;

@mweinelt the issue with `types.path` was that it doesn't work for `boot.initrd.environment.etc`, since it requires the first character to be `/`. Though, as I said before, I'm thinking we can probably get rid of `boot.initrd.environment.etc` because I bared even used it in this PR and it's easy to deal without.
