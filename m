From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Sun, 08 Nov 2020 16:27:15 +0000
Message-ID: <101933.rc519446856@nixpkgs.nixlore.dev>
In-Reply-To: <101933.patch.c16ba375f9ca@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev> <101933.patch.c16ba375f9ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#discussion_r519446856
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/1.5.nix b/pkgs/development/compilers/julia/1.5.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +  nativeBuildInputs = [ curl gfortran m4 makeWrapper patchelf perl python2 which ];
> +
> +  makeFlags =
> +    let
> +      arch = head (splitString "-" stdenv.system);
> +      march = { x86_64 = stdenv.hostPlatform.platform.gcc.arch or "x86-64"; i686 = "pentium4"; }.${arch}
> +              or (throw "unsupported architecture: ${arch}");

Hmm, I am pretty sure Julia works on aarch64 too…
