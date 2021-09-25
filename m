From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Init at 4.14
Date: Sat, 25 Sep 2021 22:56:23 +0000
Message-ID: <128592.rc716107857@nixpkgs.nixlore.dev>
In-Reply-To: <128592.rc713372493@nixpkgs.nixlore.dev>
References: <128592@nixpkgs.nixlore.dev> <128592.rc713372493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128592#discussion_r716107857
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +    sha256 = "0viw2x4ckjwiylb92w85k06b0g9pmamjy2yqs7fxfqbmfadkf1yr";
> +  };
> +in stdenvNoCC.mkDerivation rec {
> +  name = "coreboot-toolchain";
> +  version = version_coreboot;
> +  src = tar_coreboot;
> +
> +  buildInputs = [ gnat11 perl curl gnumake git bison zlib flex ];

Added zlib instead. `lib/gcc/i386-elf/8.3.0/lto1` is linked against libz.so
