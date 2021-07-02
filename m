From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: init at 0.9.2
Date: Fri, 02 Jul 2021 11:59:39 +0000
Message-ID: <128889.rc662959942@nixpkgs.nixlore.dev>
In-Reply-To: <128889.patch.c64bc214efe7@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev> <128889.patch.c64bc214efe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889#discussion_r662959942
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "sha256-yIkW6OCXhlHZ1jC8/yMAdJbSgY9K40POT2zWv6wYr5E=";
> +  };
> +  nativeBuildInputs = [ clang_12 cmake lld_12 tbb xxHash zlib openssl git ];
> +  dontUseCmakeConfigure = true;
> +  buildPhase = "make -j $NIX_BUILD_CORES";
> +  installPhase = "mkdir -p $out $out/bin $out/share/man/man1 && PREFIX=$out make install";
> +  meta = {
> +    description = "mold is a high performance drop-in replacement for existing unix linkers.";

https://storage.googleapis.com/files.tazj.in/nixdoc/manual.html#sec-standard-meta-attributes
TLDR : 
**M**old is a high performance drop-in replacement for existing unix linkers
 > (also no period)
