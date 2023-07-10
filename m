From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Mon, 10 Jul 2023 08:21:33 +0000
Message-ID: <220204.rc1257895766@nixpkgs.nixlore.dev>
In-Reply-To: <220204.rc1256713670@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev> <220204.rc1256713670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#discussion_r1257895766
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9404,6 +9404,15 @@ with pkgs;
>  
>    nodejs-slim = nodejs-slim_18;
>  
> +  # The NodeJS packages has to be build in 32bit environment if host platform is
> +  # also 32bit because it uses 32bit stubs and links against 32bit OpenSSL. The
> +  # only architecture that supports execution of 32bit is x86_64 and thus that

Yes, that is CPU-dependent on aarch64 because it relies on the CPU to actually interpret those arm instructions, as far as I know. The only way I know is to use binfmt and register an emulator. On the second note about disable of x86: you can even theoretically disable the https://www.kernelconfig.io/CONFIG_COMPAT_BINFMT_ELF?kernelversion=6.3.12 it just depends on where you draw the line between "this is expected platform support and this is not". Linux kernel provides way too many compilations knobs to cover all corners.

But I agree with the comment change (and it is done by now). This answer is only just a polemic.
