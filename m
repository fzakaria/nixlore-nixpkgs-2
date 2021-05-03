From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Mon, 03 May 2021 17:35:54 +0000
Message-ID: <121151.rc625247843@nixpkgs.nixlore.dev>
In-Reply-To: <121151.patch.5d8f586b3321@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev> <121151.patch.5d8f586b3321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#discussion_r625247843
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    sha256 = "02hvsfv1yar8bdpkfrfiiicq9qqnfhp46v6qqph9ar6khz3f1kim";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src;
> +    name = "${pname}-${version}";
> +    sha256 = "1p5yrhczp9nfijbvkmkmx1rabk5k3c1ni4k1vc0mw4jgl26lslcm";
> +  };

just curious as to why `rustPlatform.buildRustPackage` wasn't used since, it looks like you're running most of the logic.

And maybe just comment as to why `buildRustPackage` isn't suitable if there is a good reason :)
