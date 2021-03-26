From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Python: be explicit on whether it is python2 or python3 that is used
Date: Fri, 26 Mar 2021 16:55:02 +0000
Message-ID: <117593.rc602449536@nixpkgs.nixlore.dev>
In-Reply-To: <117593.patch.f812cdd3b873@nixpkgs.nixlore.dev>
References: <117593@nixpkgs.nixlore.dev> <117593.patch.f812cdd3b873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117593#discussion_r602449536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/kconfig-frontends/default.nix b/pkgs/development/tools/misc/kconfig-frontends/default.nix
> @@ -10,17 +10,15 @@ stdenv.mkDerivation rec {
>      url = "http://ymorin.is-a-geek.org/download/${basename}/${name}.tar.xz";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ bison flex gperf ncurses pythonPackages.python pythonPackages.wrapPython ];
> +  nativeBuildInputs = [ bison flex gperf pkg-config ];
> +  buildInputs = [ bash ncurses python3 ];

Bash as an buildInputs? That seems very strange.
