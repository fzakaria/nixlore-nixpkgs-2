From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhd: fix cross
Date: Mon, 17 Apr 2023 06:54:24 +0000
Message-ID: <226558.rc1168255182@nixpkgs.nixlore.dev>
In-Reply-To: <226558.rc1168252420@nixpkgs.nixlore.dev>
References: <226558@nixpkgs.nixlore.dev> <226558.rc1168252420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226558#discussion_r1168255182
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/uhd/default.nix b/pkgs/applications/radio/uhd/default.nix
> @@ -93,6 +93,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      cmake
>      pkg-config
> +    python3
>    ]
>      # If both enableLibuhd_Python_api and enableUtils are off, we don't need

It'd also be nice to test cross compilation with `enablePythonApi = true;`, and comment whether it works or not.
