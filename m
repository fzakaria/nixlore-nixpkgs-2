From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vte: respect the global systemdSupport flag
Date: Sun, 13 Mar 2022 14:26:10 +0000
Message-ID: <163859.rc825456445@nixpkgs.nixlore.dev>
In-Reply-To: <163859.rc825326894@nixpkgs.nixlore.dev>
References: <163859@nixpkgs.nixlore.dev> <163859.rc825326894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163859#discussion_r825456445
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -45,6 +46,8 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  mesonFlags = lib.optionals (!systemdSupport) [ "-D_systemd=false" ];

Sorry, by inputs I meant `propagatedBuildInputs` too.

It is actually not an official rule for Nixpkgs – it was observed as a common pattern in Nixpkgs, and some parts of the ecosystem (e.g. GNOME packaging) have stricter coding style that [incorporated it as a rule](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-ordering.md). It is a bit unfortunate that we have differing coding styles throughout Nixpkgs but package sets like GNOME contain so many packages that such extra rules are necessary to make maintenance feasible with the limited amount of maintainers. At least for GNOME, you can use [nixpkgs-hammering](https://github.com/jtojnar/nixpkgs-hammering) to check that.
