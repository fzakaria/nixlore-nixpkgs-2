From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fixes for mips cross compiling toolchains
Date: Mon, 21 Mar 2022 07:24:59 +0000
Message-ID: <165020.rc830809633@nixpkgs.nixlore.dev>
In-Reply-To: <165020.rc830707602@nixpkgs.nixlore.dev>
References: <165020@nixpkgs.nixlore.dev> <165020.rc830707602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165020#discussion_r830809633
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -490,8 +490,8 @@ rec {
>    };
>  
>    # can execute on 32bit chip
> -  gcc_mips32r2_o32 = { gcc = { arch = "mips32r2"; abi = "o32"; }; };
> -  gcc_mips32r6_o32 = { gcc = { arch = "mips32r6"; abi = "o32"; }; };
> +  gcc_mips32r2_o32 = { gcc = { arch = "mips32r2"; }; };
> +  gcc_mips32r6_o32 = { gcc = { arch = "mips32r6"; }; };

The commit messages points to an gentoo issue, where they choose a similar ABI: https://bugs.gentoo.org/515694#c2
With the current abi target gcc does not compile.
