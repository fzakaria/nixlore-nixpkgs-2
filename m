From: "dstengele" <dstengele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronsd: init module and package
Date: Wed, 06 Sep 2023 21:58:02 +0000
Message-ID: <253610.rc1317873907@nixpkgs.nixlore.dev>
In-Reply-To: <253610.rc1317180751@nixpkgs.nixlore.dev>
References: <253610@nixpkgs.nixlore.dev> <253610.rc1317180751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253610#discussion_r1317873907
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronsd.nix b/nixos/modules/services/networking/zeronsd.nix
> @@ -0,0 +1,103 @@
> [...]
> +    type = types.package;
> +    description = lib.mdDoc ''
> +      ZeroNSD package to use.
> +    '';
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services = builtins.listToAttrs (builtins.map (net: {

Hmmm, I don't have mapListToAttrs, I can only find it in https://github.com/NixOS/nixpkgs/blob/7f2ec624dda8368c0ffaee325531bf82dd714632/pkgs/top-level/release-alternatives.nix#L50 and this does not seem to be exported anywhere.
