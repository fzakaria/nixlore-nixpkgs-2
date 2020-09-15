From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: init at 3.5.0
Date: Tue, 15 Sep 2020 14:51:18 +0000
Message-ID: <98030.rc488731276@nixpkgs.nixlore.dev>
In-Reply-To: <98030.patch.ce3b4a623f11@nixpkgs.nixlore.dev>
References: <98030@nixpkgs.nixlore.dev> <98030.patch.ce3b4a623f11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98030#discussion_r488731276
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raylib/default.nix b/pkgs/development/libraries/raylib/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "raylib";
> +  version = "3.0.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/raysan5/raylib/archive/3.0.0.tar.gz";
> +    sha256 = "164d1cc1710bb8e711a495e84cc585681b30098948d67d482e11dc37d2054eab";
> +  };

Gonna have to replace the dummy `sha256` value here with the real one.
```suggestion
  src = fetchFromGitHub {
    owner = "raysan5";
    repo = "raylib";
    rev = version;
    sha256 = "0000000000000000000000000000000000000000000000000000000000000000";
  };
```
