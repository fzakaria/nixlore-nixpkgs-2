From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Mon, 28 Dec 2020 22:06:42 +0000
Message-ID: <107836.rc549501528@nixpkgs.nixlore.dev>
In-Reply-To: <107836.patch.fccc5ba32464@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev> <107836.patch.fccc5ba32464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#discussion_r549501528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapbox-gl-qml/default.nix b/pkgs/development/libraries/mapbox-gl-qml/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  version = "1.7.5";
> +  src = fetchFromGitHub {
> +    owner = "rinigus";
> +    repo = "mapbox-gl-qml";
> +    rev = version;
> +    sha256 = "1izwkfqn8jl83vihcxl2b159sqmkn1amxf92zw0h6psls2g9xhwx";
> +  };
> +  nativeBuildInputs = [ qmake ];

```suggestion
mkDerivation rec {

  pname = "mapbox-gl-qml";
  version = "1.7.5";

  src = fetchFromGitHub {
    owner = "rinigus";
    repo = "mapbox-gl-qml";
    rev = version;
    sha256 = "1izwkfqn8jl83vihcxl2b159sqmkn1amxf92zw0h6psls2g9xhwx";
  };

  nativeBuildInputs = [ qmake ];
```
