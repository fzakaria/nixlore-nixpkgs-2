From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/patroni: init
Date: Sat, 15 Jul 2023 01:19:02 +0000
Message-ID: <185039.rc1264274867@nixpkgs.nixlore.dev>
In-Reply-To: <185039.patch.c13d9d0f2387@nixpkgs.nixlore.dev>
References: <185039@nixpkgs.nixlore.dev> <185039.patch.c13d9d0f2387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185039#discussion_r1264274867
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
> @@ -0,0 +1,268 @@
> [...]
> +let
> +  cfg = config.services.patroni;
> +  defaultUser = "patroni";
> +  defaultGroup = "patroni";
> +  format = pkgs.formats.yaml { };
> +
> +  #boto doesn't support python 3.10 yet
> +  patroni = pkgs.patroni.override { pythonPackages = pkgs.python39Packages; };

It doesn't make sense to do this in a NixOS module.
