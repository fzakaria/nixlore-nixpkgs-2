From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libresolv: fix build on aarch64-darwin
Date: Fri, 26 Nov 2021 21:52:54 +0000
Message-ID: <147453.rc757702213@nixpkgs.nixlore.dev>
In-Reply-To: <147453.rc757423504@nixpkgs.nixlore.dev>
References: <147453@nixpkgs.nixlore.dev> <147453.rc757423504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147453#discussion_r757702213
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/configd/default.nix b/pkgs/os-specific/darwin/apple-source-releases/configd/default.nix
> @@ -63,6 +64,8 @@ appleDerivation' stdenv {
>      EOF
>    '';
>  
> +  ${if headersOnly then "dontBuild" else null} = headersOnly;

It definitely evals, although I never quiet understood how/if the trick works:
```
nix-repl> with import <nixpkgs> {}; stdenv.mkDerivation { name = "test"; }         
«derivation /nix/store/25nj2qsxjzrbnwjp924nfr0bfjksjf40-test.drv»

nix-repl> with import <nixpkgs> {}; stdenv.mkDerivation { name = "test"; null = 1; }
«derivation /nix/store/7zylvkwsk0gszax0x3i16ybfwsh3xrsr-test.drv»
```
