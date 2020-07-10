From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] certbot: add certbot.withPlugins
Date: Fri, 10 Jul 2020 05:49:15 +0000
Message-ID: <92786.rc452634732@nixpkgs.nixlore.dev>
In-Reply-To: <92786.rc452178112@nixpkgs.nixlore.dev>
References: <92786@nixpkgs.nixlore.dev> <92786.rc452178112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92786#discussion_r452634732
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
> @@ -38,6 +40,25 @@ buildPythonApplication rec {
>  
>    checkInputs = [ pytest_xdist pytest dateutil ];
>  
> +  # certbot.withPlugins has a similar calling convention as python*.withPackages
> +  # it gets invoked with a lambda, and invokes that lambda with the python package set matching certbot's:
> +  # certbot.withPlugins (cp: [ cp.certbot-dns-foo ])
> +  passthru.withPlugins = f: let

it needs to use `buildPythonPackage` in order to be included
