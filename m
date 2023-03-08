From: "duxovni" <duxovni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] decker: init at 1.31
Date: Wed, 08 Mar 2023 04:27:31 +0000
Message-ID: <206472.rc1128961997@nixpkgs.nixlore.dev>
In-Reply-To: <206472.r1329957648@nixpkgs.nixlore.dev>
References: <206472@nixpkgs.nixlore.dev> <206472.r1329957648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206472#discussion_r1128961997
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/decker/default.nix b/pkgs/applications/misc/decker/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    SDL2
> +    SDL2_image
> +    multimarkdown
> +    unixtools.xxd
> +  ];
> +
> +  doCheck = true;
> +

```suggestion
, fetchFromGitHub
, fetchpatch
, SDL2
, SDL2_image
, unixtools
, multimarkdown
}:

stdenv.mkDerivation rec {
  pname = "decker";
  version = "1.12";

  src = fetchFromGitHub {
    owner = "JohnEarnest";
    repo = "Decker";
    rev = "v${version}";
    sha256 = "sha256-NZudcJIxLq9dk7ayT8RdpOh6ObP0FANZu9CI0UCyKjg=";
  };

  buildInputs = [
    SDL2
    SDL2_image
    multimarkdown
    unixtools.xxd
  ];

  doCheck = true;

  patches = [
    (fetchpatch {
      url = "https://patch-diff.githubusercontent.com/raw/JohnEarnest/Decker/pull/53.diff";
      sha256 = "sha256-7X0KBuNV+yp0HBTJ17WfJhFudv6QqFn+nYbADV1A+BA=";
    })
  ];

```
