From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cri-o: add `networkDir` option
Date: Wed, 23 Sep 2020 13:07:45 +0000
Message-ID: <98086.rc493567179@nixpkgs.nixlore.dev>
In-Reply-To: <98086.rc493234854@nixpkgs.nixlore.dev>
References: <98086@nixpkgs.nixlore.dev> <98086.rc493234854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98086#discussion_r493567179
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
> @@ -80,60 +85,67 @@ in
> [...]
> +        ''}
> +      '';
> +
> +      # Enable common /etc/containers configuration
> +      virtualisation.containers.enable = true;
> +
> +      # Loopback should be always added independently if a custom network dir is used or not
> +      environment.etc."cni/net.d/99-loopback.conf".source = copyFile "${pkgs.cri-o-unwrapped.src}/contrib/cni/99-loopback.conf";

This should work:

```nix
    networkDir = mkOption {
      type = types.nullOr types.path;
      default = null;
      description = "...";
      internal = true;
    };
```
