From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 07 Oct 2022 19:46:11 +0000
Message-ID: <194634.rc990452779@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc990452271@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc990452271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990452779
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
> @@ -0,0 +1,329 @@
> [...]
> +    });
> +
> +    clang-manpages = lowPrio (tools.libclang.override {
> +      enableManpages = true;
> +      python3 = pkgs.python3;  # don't use python-boot
> +    });
> +
> +    # Needs package for spinhx-automodapi: https://github.com/astropy/sphinx-automodapi

got it, thanks!

I rebased and added it as a dep but hit some other issues with `sphinx`; I'll get back to this after fixing the libcxxabi issue.
