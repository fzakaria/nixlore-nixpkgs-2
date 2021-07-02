From: "nitsky" <nitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Fri, 02 Jul 2021 16:10:34 +0000
Message-ID: <128889.rc663118584@nixpkgs.nixlore.dev>
In-Reply-To: <128889.rc662956106@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.rc662956106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r663118584
X-GitHub-Login: nitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    owner = "rui314";
> +    repo = "mold";
> +    rev = "v${version}";
> +    sha256 = "sha256-yIkW6OCXhlHZ1jC8/yMAdJbSgY9K40POT2zWv6wYr5E=";
> +  };
> +  nativeBuildInputs = [ clang_12 cmake lld_12 tbb xxHash zlib openssl git ];
> +  dontUseCmakeConfigure = true;
> +  buildPhase = "make -j $NIX_BUILD_CORES";

I removed the custom `buildPhase` entirely, and I find that still only one CPU core is used.
