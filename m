From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sane: Add support for the unfree Fujitsu ScanSnap drivers
Date: Fri, 30 Jul 2021 13:29:22 +0000
Message-ID: <132074.rc679925842@nixpkgs.nixlore.dev>
In-Reply-To: <132074.rc679924059@nixpkgs.nixlore.dev>
References: <132074@nixpkgs.nixlore.dev> <132074.rc679924059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132074#discussion_r679925842
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane.nix b/nixos/modules/services/hardware/sane.nix
> @@ -4,7 +4,11 @@ with lib;
>  
>  let
>  
> -  pkg = pkgs.sane-backends;
> +  pkg = pkgs.sane-backends.override
> +    (lib.optionalAttrs config.hardware.sane.drivers.scanSnap.enable {
> +      scanSnapDriversUnfree = true;

Hrm I can just leave out the optionalAttrs now that I think about it. Good catch.
