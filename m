From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: add extraPackages option
Date: Thu, 25 May 2023 19:35:32 +0000
Message-ID: <230109.rc1205933164@nixpkgs.nixlore.dev>
In-Reply-To: <230109.patch.4f1ccb7fc58e@nixpkgs.nixlore.dev>
References: <230109@nixpkgs.nixlore.dev> <230109.patch.4f1ccb7fc58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230109#discussion_r1205933164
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

Whats the usecase for gnutar and gzip?
