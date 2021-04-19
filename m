From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 19 Apr 2021 12:17:39 +0000
Message-ID: <119719.rc615796391@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.7b7f3dfbe4db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615796391
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -0,0 +1,272 @@
> [...]
> +          -P /run/seafile/server.pid \
> +          -p /run/seafile
> +        '';
> +        PIDFile = "/run/seafile/server.pid";
> +      };
> +      preStart = ''
> +        mkdir -p ${seafRoot}/{conf,data}
> +        mkdir -p ${dataDir}/library-template

This could be replaced with `StateDirectory = [ "seafile" "seafile/conf" "seafile/data" "seafile/data/library-template" ];`, etc...
