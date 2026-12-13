From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] frigate: add hailo8l support
Date: Sun, 13 Dec 2026 23:25:17 +0000
Message-ID: <591153.rc4906831980@nixpkgs.nixlore.dev>
In-Reply-To: <591153.rc4906686180@nixpkgs.nixlore.dev>
References: <591153@nixpkgs.nixlore.dev> <591153.rc4906686180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591153#discussion_r4906831980
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
> @@ -736,6 +737,9 @@ in
>        pcie.enable = mkDefault withCoralPCI;
>      };
>  
> +    boot.extraModulePackages = lib.optionals withHailo8l [ config.boot.kernelPackages.hailo8 ];
> +    hardware.firmware = lib.optionals withHailo8l [ pkgs.hailo8-firmware ];
> +

I get the suspicion that your prose is LLM generated. This is not allowed in nixpkgs per https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#use-of-llm-output-in-prose.
