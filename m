From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add a suggestion to use networkd options
Date: Thu, 15 Sep 2022 16:34:14 +0000
Message-ID: <191352.rc972208471@nixpkgs.nixlore.dev>
In-Reply-To: <191352.patch.12d64e041b4f@nixpkgs.nixlore.dev>
References: <191352@nixpkgs.nixlore.dev> <191352.patch.12d64e041b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191352#discussion_r972208471
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -436,7 +436,13 @@ in
>      networking.wireguard = {
>  
>        enable = mkOption {
> -        description = lib.mdDoc "Whether to enable WireGuard.";
> +        description = lib.mdDoc ''

Do we already pull in the module package for old kernels when networkd config for wireguard is present? If not, that's something we should maybe think about. Though I'm not sure we have many people using such old kernels?
