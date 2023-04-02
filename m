From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codon: init at 0.15.5
Date: Sun, 02 Apr 2023 06:57:54 +0000
Message-ID: <224257.rc1155253565@nixpkgs.nixlore.dev>
In-Reply-To: <224257.rc1155193265@nixpkgs.nixlore.dev>
References: <224257@nixpkgs.nixlore.dev> <224257.rc1155193265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224257#discussion_r1155253565
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/codon/default.nix b/pkgs/development/compilers/codon/default.nix
> @@ -0,0 +1,151 @@
> [...]
> +          "-DLLVM_TARGETS_TO_BUILD=all"
> +          "-DLLVM_USE_LINKER=lld"
> +          "-S ../llvm"
> +        )
> +      '';
> +
> +      cmakeFlags = [
> +      ];

I used them at first, but the [`nixpkgs-hammer`](https://github.com/jtojnar/nixpkgs-hammering) tool suggested to use `cmakeFlagsArray` because of the spaces. [Here](https://github.com/jtojnar/nixpkgs-hammering/blob/243b81c687aac33d6716957c0cd2235c81631044/overlays/no-flags-spaces.nix)'s the check.
