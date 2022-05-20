From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferium: init at 4.1.1
Date: Fri, 20 May 2022 13:15:12 +0000
Message-ID: <173201.rc878132215@nixpkgs.nixlore.dev>
In-Reply-To: <173201.patch.fe74b42010c3@nixpkgs.nixlore.dev>
References: <173201@nixpkgs.nixlore.dev> <173201.patch.fe74b42010c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173201#discussion_r878132215
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ferium/default.nix b/pkgs/games/ferium/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "gorilla-devs";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "x781dQpG0N6pcEuF8C1R8g6cUNIevOTUMG30ruJY9+Y=";
> +  };
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.Security ];

```suggestion
{ lib, stdenv, fetchFromGitHub, rustPlatform, Security }:

rustPlatform.buildRustPackage rec {
  pname = "ferium";
  version = "4.0.0";

  src = fetchFromGitHub {
    owner = "gorilla-devs";
    repo = pname;
    rev = "v${version}";
    sha256 = "x781dQpG0N6pcEuF8C1R8g6cUNIevOTUMG30ruJY9+Y=";
  };

  buildInputs = lib.optionals stdenv.isDarwin [ Security ];
```
