From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btop: Add darwin support
Date: Mon, 27 Dec 2021 23:12:23 +0000
Message-ID: <151976.rc775668625@nixpkgs.nixlore.dev>
In-Reply-To: <151976.patch.0aaf5768e5f6@nixpkgs.nixlore.dev>
References: <151976@nixpkgs.nixlore.dev> <151976.patch.0aaf5768e5f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151976#discussion_r775668625
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
> @@ -14,14 +17,36 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-uKR1ogQwEoyxyWBiLnW8BsOsYgTpeIpKrKspq0JwYjY=";
>    };
>  
> +  nativeBuildInputs = lib.optionals stdenv.isDarwin [ gcc11 ];

When a darwin package requires gcc we tend to achieve this by switching out the `stdenv` for a `gccStdenv` e.g. `gcc11Stdenv`. Supplying gcc as an additional input results in a funny environment that has access to both compilers. See usages of `gccStdenv` in `all-packages.nix` for examples.
