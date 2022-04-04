From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/stage-1-systemd: Implement job scripts
Date: Mon, 04 Apr 2022 10:49:01 +0000
Message-ID: <167153.rc841604701@nixpkgs.nixlore.dev>
In-Reply-To: <167153.rc841563670@nixpkgs.nixlore.dev>
References: <167153@nixpkgs.nixlore.dev> <167153.rc841563670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167153#discussion_r841604701
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -284,71 +284,107 @@ in rec {
> [...]
> -        '';
> -      };
> +  };
> +
> +  config = mkMerge [
> +    (mkIf (config.preStart != "") rec {
> +      jobScripts = makeJobScript "${name}-pre-start" config.preStart;
> +      serviceConfig.ExecStartPre = [ jobScripts ];

So do you want me to just write `makeJobScript` twice?
