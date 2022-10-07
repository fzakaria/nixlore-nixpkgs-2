From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: allow use without polkit
Date: Fri, 07 Oct 2022 07:05:59 +0000
Message-ID: <189718.rc989747881@nixpkgs.nixlore.dev>
In-Reply-To: <189718.rc976539998@nixpkgs.nixlore.dev>
References: <189718@nixpkgs.nixlore.dev> <189718.rc976539998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189718#discussion_r989747881
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -5,6 +5,10 @@ with lib;
>  let
>    cfgFile = pkgs.writeText "reader.conf" config.services.pcscd.readerConfig;
>  
> +  package = if config.security.polkit.enable
> +              then pkgs.pcscliteWithPolkit

The [answer](https://matrix.to/#/%23dev%3Anixos.org/%24FZSSO-Q7LyfhpxF1kJR6eQBm5ZOog9_I2cmZRYM8PI4) is no.
