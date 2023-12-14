From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inadyn: init
Date: Thu, 14 Dec 2023 23:06:31 +0000
Message-ID: <260962.rc1427392775@nixpkgs.nixlore.dev>
In-Reply-To: <260962.patch.121490461b1c@nixpkgs.nixlore.dev>
References: <260962@nixpkgs.nixlore.dev> <260962.patch.121490461b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260962#discussion_r1427392775
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/inadyn.nix b/nixos/modules/services/networking/inadyn.nix
> @@ -0,0 +1,205 @@
> [...]
> +      };
> +    in
> +    {
> +      enable = mkEnableOption (mdDoc ''
> +        synchronise your machine's IP address with a dynamic DNS provider using inadyn
> +      '');
> +      interval = mkOption {
> +        default = "*-*-* *:*:00";

not sure if we want to run this every minute. ddclient is every 10 minues: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/ddclient.nix#L107
