From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-z80e: init at 0.5.0
Date: Sat, 17 Oct 2020 06:27:19 +0000
Message-ID: <99288.rc506827720@nixpkgs.nixlore.dev>
In-Reply-To: <99288.rc506658534@nixpkgs.nixlore.dev>
References: <99288@nixpkgs.nixlore.dev> <99288.rc506658534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99288#discussion_r506827720
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/knightos/z80e/default.nix b/pkgs/development/tools/knightos/z80e/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KnightOS";
> +    repo = "z80e";
> +    rev = version;
> +    sha256 = "18nnip6nv1pq19bxgd07fv7ci3c5yj8d9cip97a4zsfab7bmbq6k";
> +  };
> +
> +  nativeBuildInputs = [ cmake readline SDL2 ];

You should think of `nativeBuildInputs` and `buildInputs` in terms of cross-compilation. Say, you are compiling for aarch64-linux on a x86_64-linux machine. In GNU terminology aarch64-linux is the host platform and x86_64-linux the build platform. Then:

* `nativeBuildInputs` are dependencies that should be used on the *build platform*.
* `buildInputs` are dependencies that should be used on the *host platform*.

So, typically you will find things like build tools in `nativeBuildInputs` and libraries that the program uses during runtime in `buildInputs`.
