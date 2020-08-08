From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/packetbeat: Add basic module for packetbeat
Date: Sat, 08 Aug 2020 12:04:39 +0000
Message-ID: <94862.rc467458614@nixpkgs.nixlore.dev>
In-Reply-To: <94862.r463798721@nixpkgs.nixlore.dev>
References: <94862@nixpkgs.nixlore.dev> <94862.r463798721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94862#discussion_r467458614
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/packetbeat.nix b/nixos/modules/services/logging/packetbeat.nix
> @@ -0,0 +1,185 @@
> [...]
> +        description = ''
> +          Directory below <literal>/var/lib/</literal> to store packetbeat's
> +          own logs and other data. This directory will be created automatically
> +          using systemd's StateDirectory mechanism.
> +        '';
> +      };
> +
> +      configFlows = mkOption {

If this is just `yaml` does it even need is open option? [RFC42](https://github.com/NixOS/rfcs/pull/42) has been promoting a `settings` option which I think would benefit this module greatly.
