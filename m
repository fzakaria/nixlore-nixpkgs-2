From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.paddle_bfloat: build from source
Date: Tue, 18 Jul 2023 04:56:06 +0000
Message-ID: <243898.rc1266221079@nixpkgs.nixlore.dev>
In-Reply-To: <243898.rc1266218817@nixpkgs.nixlore.dev>
References: <243898@nixpkgs.nixlore.dev> <243898.rc1266218817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243898#discussion_r1266221079
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddle-bfloat/default.nix b/pkgs/development/python-modules/paddle-bfloat/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchPypi {
> +    pname = "paddle_bfloat";
> +    inherit version;
> +    hash = "sha256-mrjQCtLsXOvqeHHMjuMx65FvMfZ2+wTh1ao9ZJE+9xw=";
> +  };
> +
> +  postPatch = ''
> +    sed '1i#include <memory>' -i bfloat16.cc # gcc12

besides this, LGTM.
