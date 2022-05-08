From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-base: fix eval
Date: Sun, 08 May 2022 09:34:14 +0000
Message-ID: <172040.rc867463189@nixpkgs.nixlore.dev>
In-Reply-To: <172040.rc867456956@nixpkgs.nixlore.dev>
References: <172040@nixpkgs.nixlore.dev> <172040.rc867456956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172040#discussion_r867463189
X-GitHub-Login: K900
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

Pretty sure that will loop. Also this is more consistent with the test driver.
