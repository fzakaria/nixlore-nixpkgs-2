From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modprobe options in stage-1
Date: Fri, 04 Feb 2022 13:21:47 +0000
Message-ID: <157839.rc799459063@nixpkgs.nixlore.dev>
In-Reply-To: <157839@nixpkgs.nixlore.dev>
References: <157839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157839#discussion_r799459063
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/kvmgt.nix b/nixos/modules/virtualisation/kvmgt.nix
> @@ -49,7 +49,9 @@ in {
>      };
>  
>      boot.kernelModules = [ "kvmgt" ];
> -    boot.kernelParams = [ "i915.enable_gvt=1" ];
> +    boot.extraModprobeConfig = ''
> +      options i915 enable_gvt=1

At least this option is problematic. Many people load i915 already in initrd i.e. to be able to enter a password.
Since we don't have the configuration in initrd, it would be ignored in this case.
