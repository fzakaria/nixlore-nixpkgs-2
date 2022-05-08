From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-base: fix eval
Date: Sun, 08 May 2022 08:44:34 +0000
Message-ID: <172040.rc867456956@nixpkgs.nixlore.dev>
In-Reply-To: <172040.patch.e994576b0d28@nixpkgs.nixlore.dev>
References: <172040@nixpkgs.nixlore.dev> <172040.patch.e994576b0d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172040#discussion_r867456956
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
> @@ -46,5 +46,5 @@ with lib;
>      done
>    '';
>  
> -  system.stateVersion = mkDefault "18.03";
> +  system.stateVersion = lib.mkDefault lib.trivial.release;

https://nixos.org/manual/nixos/unstable/options.html#opt-system.stateVersion says `config.system.nixos.release`, I guess that isn't meaningfully different?
