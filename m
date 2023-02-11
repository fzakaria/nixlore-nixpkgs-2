From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk: init at 0.20.0
Date: Sat, 11 Feb 2023 10:05:04 +0000
Message-ID: <214481.rc1103586359@nixpkgs.nixlore.dev>
In-Reply-To: <214481.patch.206da520053c@nixpkgs.nixlore.dev>
References: <214481@nixpkgs.nixlore.dev> <214481.patch.206da520053c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214481#discussion_r1103586359
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/squawk/default.nix b/pkgs/development/tools/squawk/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, libiconv
> +, libpg_query13
> +, openssl
> +, pkg-config
> +, rustPlatform
> +, stdenv
> +}:
> +rustPlatform.buildRustPackage rec {

Since `libpg_query13` is only used by this package, I prefer to override it here:
```suggestion
let
  libpg_query13 = libpg_query.overrideAttrs (_: rec {
    version = "13-2.2.0";
    src = fetchFromGitHub {
      owner = "pganalyze";
      repo = "libpg_query";
      rev = version;
      hash = "sha256-gEkcv/j8ySUYmM9lx1hRF/SmuQMYVHwZAIYOaCQWAFs=";
    };
  });
in
rustPlatform.buildRustPackage rec {
```
