From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fixes for mips cross compiling toolchains
Date: Mon, 21 Mar 2022 01:28:55 +0000
Message-ID: <165020.rc830707602@nixpkgs.nixlore.dev>
In-Reply-To: <165020.patch.73d4e5feb157@nixpkgs.nixlore.dev>
References: <165020@nixpkgs.nixlore.dev> <165020.patch.73d4e5feb157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165020#discussion_r830707602
X-GitHub-Login: ghost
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

Why did you remove the `abi` attribute?  Do you believe it is set incorrectly?

See also [this](https://github.com/a-m-joseph/nixpkgs/commit/f0af3de7b03d4482e87320854d22ee3e4d59111f), which might at least partially resolve any errors you may have encountered while trying to use `abi="o32"`.
