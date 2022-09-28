From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdsh: Fix building on aarch64-darwin
Date: Wed, 28 Sep 2022 13:21:30 +0000
Message-ID: <193232.rc982399510@nixpkgs.nixlore.dev>
In-Reply-To: <193232.patch.749fb432008e@nixpkgs.nixlore.dev>
References: <193232@nixpkgs.nixlore.dev> <193232.patch.749fb432008e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193232#discussion_r982399510
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pdsh/default.nix b/pkgs/tools/networking/pdsh/default.nix
> @@ -9,9 +9,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1s91hmhrz7rfb6h3l5k97s393rcm1ww3svp8dx5z8vkkc933wyxl";
>    };
>  
> -  buildInputs = [ perl readline ssh ]
> +  buildInputs = [ perl readline ssh autoreconfHook ]

I think autoreconfHook goes in nativeBuildInputs.
