From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pwntools + unicorn update
Date: Sun, 26 Jul 2020 18:50:19 +0000
Message-ID: <93927.rc460560686@nixpkgs.nixlore.dev>
In-Reply-To: <93927.rc460549087@nixpkgs.nixlore.dev>
References: <93927@nixpkgs.nixlore.dev> <93927.rc460549087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93927#discussion_r460560686
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unicorn-emu/default.nix b/pkgs/development/libraries/unicorn-emu/default.nix
> @@ -1,18 +1,25 @@
> [...]
>  
>    configurePhase = '' patchShebangs make.sh '';
>    buildPhase = '' ./make.sh '' + stdenv.lib.optionalString stdenv.isDarwin "macos-universal-no";
>    installPhase = '' env PREFIX=$out ./make.sh install '';
>  
> +  NIX_CFLAGS_COMPILE = "-Wno-error";
> +  doCheck = true;
> +  checkPhase = ''

I found it, that default only works with the default `buildPhase`, as it sets the `foundMakefile` variable that is later being used in the default `checkPhase`.
