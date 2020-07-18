From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bloop: 1.3.4 -> 1.4.3
Date: Sat, 18 Jul 2020 20:21:49 +0000
Message-ID: <91758.rc456824473@nixpkgs.nixlore.dev>
In-Reply-To: <91758.rc456161446@nixpkgs.nixlore.dev>
References: <91758@nixpkgs.nixlore.dev> <91758.rc456161446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91758#discussion_r456824473
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bloop/default.nix b/pkgs/development/tools/build-managers/bloop/default.nix
> @@ -1,78 +1,92 @@
> [...]
> +    outputHashAlgo = "sha256";
> +    outputHash     = if stdenv.isLinux && stdenv.isx86_64 then "1ncl34f39mvk0zb5jl1l77cwjdg3xfnhjxbzz11pdfqw0d7wqywj"
> +                     else if stdenv.isDarwin && stdenv.isx86_64 then "06c885w088yvh8l1r1jbrz0549gx2xvc8xr6rlxy6y27jk5655p2"
> +                     else throw "unsupported platform";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook ] ;
> +  phases = [ "installPhase" "fixupPhase" ];

It's replaced by dontUnpack = true.
