From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Init at 4.14
Date: Sat, 25 Sep 2021 23:06:35 +0000
Message-ID: <128592.rc716108720@nixpkgs.nixlore.dev>
In-Reply-To: <128592.rc713372957@nixpkgs.nixlore.dev>
References: <128592@nixpkgs.nixlore.dev> <128592.rc713372957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128592#discussion_r716108720
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  version_acpica	= "20200925";
> +  version_nasm		= "2.15.05";
> +
> +  tar_name_gmp = "gmp-${version_gmp}.tar.xz";
> +  tar_gmp = fetchurl {
> +    url = "https://ftpmirror.gnu.org/gmp/${tar_name_gmp}";
> +    sha256 = "09hmg8k63mbfrx1x3yy6y1yzbbq85kw5avbibhcgrg9z3ganr3i5";
> +  };

I'm not sure if I understand your question correctly. Using the NixOS packages is not possible since the coreboot toolchain requires specific versions and also some patches in addition. Also, the components might be built with different compiler flags. Porting all that stuff to NixOS requires too much effort. So it's just easier to use the buildgcc script.
