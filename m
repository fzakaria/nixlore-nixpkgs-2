From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] anbox: unbreak
Date: Sun, 03 Sep 2023 23:24:10 +0000
Message-ID: <253146.rc1314332824@nixpkgs.nixlore.dev>
In-Reply-To: <253146.rc1314330191@nixpkgs.nixlore.dev>
References: <253146@nixpkgs.nixlore.dev> <253146.rc1314330191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253146#discussion_r1314332824
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/anbox.nix b/nixos/modules/virtualisation/anbox.nix
> @@ -5,7 +5,9 @@ with lib;
>  let
>  
>    cfg = config.virtualisation.anbox;
> -  kernelPackages = config.boot.kernelPackages;
> +  inherit (config.boot) kernelPackages;
> +  inherit (kernelPackages) kernel;

No, it's a leftover from squashing a few patches.
