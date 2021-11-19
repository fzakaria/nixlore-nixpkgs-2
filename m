From: "GWspekulatius" <GWspekulatius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: remove serialSpeed option
Date: Fri, 19 Nov 2021 08:08:00 +0000
Message-ID: <146525.rc752937211@nixpkgs.nixlore.dev>
In-Reply-To: <146525.rc752601976@nixpkgs.nixlore.dev>
References: <146525@nixpkgs.nixlore.dev> <146525.rc752601976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146525#discussion_r752937211
X-GitHub-Login: GWspekulatius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -92,17 +92,6 @@ in
>          '';
>        };
>  
> -      serialSpeed = mkOption {

`
serviceConfig.ExecStartPre = "${pkgs.coreutils}/bin/stty -F /dev/ttyUSB0 115200";
`
or for non standard baudrate you can do
`boot.kernelParams = ["console=ttyS2,1500000"]`
according to https://github.com/NixOS/nixpkgs/pull/128079
