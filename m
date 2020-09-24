From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: disable by default
Date: Thu, 24 Sep 2020 20:44:24 +0000
Message-ID: <98629.rc494599584@nixpkgs.nixlore.dev>
In-Reply-To: <98629.rc494593201@nixpkgs.nixlore.dev>
References: <98629@nixpkgs.nixlore.dev> <98629.rc494593201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98629#discussion_r494599584
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -253,7 +253,7 @@ in
>        fontconfig = {
>          enable = mkOption {
>            type = types.bool;
> -          default = true;
> +          default = false;

IIRC the consensus was to use `stateVersion` only for stateful things, not to delay breaking changes in NixOS options. It has the added benefit that any issues will be picked up be people running unstable as soon as possible.
