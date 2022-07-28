From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cgit: init
Date: Thu, 28 Jul 2022 08:46:01 +0000
Message-ID: <167319.rc931947749@nixpkgs.nixlore.dev>
In-Reply-To: <167319.rc931908776@nixpkgs.nixlore.dev>
References: <167319@nixpkgs.nixlore.dev> <167319.rc931908776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167319#discussion_r931947749
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cgit.nix b/nixos/modules/services/networking/cgit.nix
> @@ -0,0 +1,201 @@
> [...]
> +    services.nginx.virtualHosts = mkMerge (mapAttrsToList (_: cfg: {
> +      ${cfg.nginx.virtualHost} = {
> +        locations = (
> +          genAttrs'
> +            [ "cgit.css" "cgit.png" "favicon.ico" "robots.txt" ]
> +            (name: nameValuePair "= ${stripLocation cfg}/${name}" {
> +              extraConfig = ''
> +                alias ${pkgs.cgit}/cgit/${name};

Nothing - just personal preference, really. It would however allow someone to use two different builds under different virtual hosts, although I have to admit I can't really come up with a reason why someone would need that…
