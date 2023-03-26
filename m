From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_16: init
Date: Sun, 26 Mar 2023 21:44:55 +0000
Message-ID: <223282.rc1148653160@nixpkgs.nixlore.dev>
In-Reply-To: <223282.rc1148649625@nixpkgs.nixlore.dev>
References: <223282@nixpkgs.nixlore.dev> <223282.rc1148649625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223282#discussion_r1148653160
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/16/clang/default.nix b/pkgs/development/compilers/llvm/16/clang/default.nix
> @@ -0,0 +1,128 @@
> [...]
> +    pname = "clang-manpages";
> +
> +    ninjaFlags = [ "docs-clang-man" ];
> +
> +    installPhase = ''
> +      mkdir -p $out/share/man/man1
> +      # Manually install clang manpage
> +      cp docs/man/*.1 $out/share/man/man1/

Can you apply this as a patch to all LLVM relevant versions? This PR is not the place for this.
We will pick it up through recopying the tree from 15.
