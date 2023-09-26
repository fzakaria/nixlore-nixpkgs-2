From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yajl: 2.1.0 -> unstable-2022-04-20
Date: Tue, 26 Sep 2023 17:49:55 +0000
Message-ID: <257470.rc1337585018@nixpkgs.nixlore.dev>
In-Reply-To: <257470.patch.67f2ad5e8806@nixpkgs.nixlore.dev>
References: <257470@nixpkgs.nixlore.dev> <257470.patch.67f2ad5e8806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257470#discussion_r1337585018
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yajl/default.nix b/pkgs/development/libraries/yajl/default.nix
> @@ -1,18 +1,26 @@
> [...]
> -    rev = "refs/tags/${version}";
> -    sha256 = "00yj06drb6izcxfxfqlhimlrb089kka0w0x8k27pyzyiq7qzcvml";
> +    rev = "49923ccb2143e36850bcdeb781e2bcdf5ce22f15";
> +    hash = "sha256-9bMPA5FpyBp8fvG/kkT/MnhYtdqg3QzOnmDFXKwJVW0=";
>    };
>  
> +  patches = lib.optionals stdenv.hostPlatform.isStatic [
> +    ./disable_shared.patch

Can we not fix upstream to not generate shared libraries when BUILD_SHARED_LIBS is off?
