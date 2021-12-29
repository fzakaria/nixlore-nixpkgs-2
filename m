From: "Steven0351" <Steven0351@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btop: Add darwin support
Date: Wed, 29 Dec 2021 23:04:08 +0000
Message-ID: <151976.rc776519634@nixpkgs.nixlore.dev>
In-Reply-To: <151976.rc775668625@nixpkgs.nixlore.dev>
References: <151976@nixpkgs.nixlore.dev> <151976.rc775668625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151976#discussion_r776519634
X-GitHub-Login: Steven0351
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
> @@ -14,14 +17,36 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-uKR1ogQwEoyxyWBiLnW8BsOsYgTpeIpKrKspq0JwYjY=";
>    };
>  
> +  nativeBuildInputs = lib.optionals stdenv.isDarwin [ gcc11 ];

So, in my ignorance in how nixpkgs works, I'm actually seeing in all-packages.nix that stdenv for btop is already being set to gcc11Stdenv. I based the darwin implementation off of what I came up with for a local package I have set up to use btop on my machines, which of course was not setting stdenv to gcc11Stdenv. Thank you for pointing this out, I never would have thought to look there. Will be updating the PR shortly.
