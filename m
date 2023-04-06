From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cryptography: 39.0.1 -> 40.0.1
Date: Thu, 06 Apr 2023 14:57:33 +0000
Message-ID: <224890.rc1159919846@nixpkgs.nixlore.dev>
In-Reply-To: <224890.rc1159840165@nixpkgs.nixlore.dev>
References: <224890@nixpkgs.nixlore.dev> <224890.rc1159840165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224890#discussion_r1159919846
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -28,26 +29,27 @@ let
> [...]
> +    hash = "sha256-gFfDTc2QWBWHBCycVH1dYlCsWQMVcRZfOBIau+njtDU=";
>    };
>  
>    cargoRoot = "src/rust";
>  
>    nativeBuildInputs = lib.optionals (!isPyPy) [
>      cffi
> +    pkg-config

Nope, builds without pkg-config, because it also doesn't use cffi.
