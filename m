From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: add extraPackages option
Date: Thu, 01 Jun 2023 11:38:01 +0000
Message-ID: <230109.rc1213019292@nixpkgs.nixlore.dev>
In-Reply-To: <230109.rc1205933164@nixpkgs.nixlore.dev>
References: <230109@nixpkgs.nixlore.dev> <230109.rc1205933164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230109#discussion_r1213019292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -158,6 +158,15 @@ in
> [...]
>      };
> +
> +    extraPackages = mkOption {
> +      type = types.listOf types.package;
> +      default = [ ];
> +      example = literalExpression "with pkgs; [ crio gnutar gzip ]";
> +      description = lib.mdDoc ''
> +        Extra packages to add to PATH for the docker daemon process.

Shouldn't that rather be fixed in criu in addition to this option?
