From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [reverted] python2 and python3: reproducible builds
Date: Wed, 30 Dec 2020 15:03:23 +0000
Message-ID: <107965.rc550224621@nixpkgs.nixlore.dev>
In-Reply-To: <107965.patch.8883f85d4bc3@nixpkgs.nixlore.dev>
References: <107965@nixpkgs.nixlore.dev> <107965.patch.8883f85d4bc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107965#discussion_r550224621
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
> @@ -27,7 +27,10 @@
>  , sha256
>  , passthruFun
>  , static ? false
> -, enableOptimizations ? (!stdenv.isDarwin)
> +, stripBytecode ? reproducible
> +, rebuildBytecode ? true #stdenv.hostPlatform == stdenv.buildPlatform

should check cross
