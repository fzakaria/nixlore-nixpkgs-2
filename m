From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for multiple devices in the gpsd daemon
Date: Wed, 05 Apr 2023 02:54:01 +0000
Message-ID: <224554.rc1157963592@nixpkgs.nixlore.dev>
In-Reply-To: <224554.patch.0490524e15ac@nixpkgs.nixlore.dev>
References: <224554@nixpkgs.nixlore.dev> <224554.patch.0490524e15ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224554#discussion_r1157963592
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gpsd.nix b/nixos/modules/services/misc/gpsd.nix
> @@ -109,13 +114,16 @@ in
>        after = [ "network.target" ];
>        serviceConfig = {
>          Type = "forking";
> -        ExecStart = ''
> +        ExecStart = let
> +          devices =
> +            lib.strings.concatMapStringsSep " " (d: ''"${d}"'') cfg.devices;

this would be better off using `utils.escapeSystemdExecArgs` than with wrapping in quotes. systemd `%` expansions and environment variable replacement could mess up urls?
