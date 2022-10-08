From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Sat, 08 Oct 2022 03:51:25 +0000
Message-ID: <194634.rc990583868@nixpkgs.nixlore.dev>
In-Reply-To: <194634.rc990452271@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.rc990452271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r990583868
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

@lovesegfault my bad; lldb's build doesn't actually seem to add `sphinx-automodapi` to the extension list unless the HTML docs are being built (which we don't build)

Their solution for handling the warnings caused by `automod` directives still showing up in manpage doc source files is to... not promote warnings to errors.

Regardless, this is now fixed: https://github.com/NixOS/nixpkgs/pull/194634/commits/bb9c0851a76a82db76ad7a6512f697e7dfe27bcc.
