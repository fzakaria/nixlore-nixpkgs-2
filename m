From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] styx: adapt to upstream derivation, fix build function
Date: Wed, 31 Aug 2022 15:35:38 +0000
Message-ID: <189123.rc959737153@nixpkgs.nixlore.dev>
In-Reply-To: <189123.rc959693125@nixpkgs.nixlore.dev>
References: <189123@nixpkgs.nixlore.dev> <189123.rc959693125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189123#discussion_r959737153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/styx/default.nix b/pkgs/applications/misc/styx/default.nix
> @@ -15,27 +13,18 @@ stdenv.mkDerivation rec {
>  
>    server = "${caddy}/bin/caddy";
>    linkcheck = "${linkchecker}/bin/linkchecker";
> +  nixpkgs = pkgs.path;

I think this could cause a rebuild of this package with every new checkout of nixpkgs, hence we would a very strong reason to do this. Why do want this? What are we trying to achieve here?
