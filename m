From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pwntools + unicorn update
Date: Sun, 26 Jul 2020 16:48:02 +0000
Message-ID: <93927.rc460548816@nixpkgs.nixlore.dev>
In-Reply-To: <93927.patch.8b633d8b3c6d@nixpkgs.nixlore.dev>
References: <93927@nixpkgs.nixlore.dev> <93927.patch.8b633d8b3c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93927#discussion_r460548816
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/unicorn-emu/default.nix b/pkgs/development/libraries/unicorn-emu/default.nix
> @@ -1,18 +1,25 @@
> [...]
>    installPhase = '' env PREFIX=$out ./make.sh install '';
>  
> +  NIX_CFLAGS_COMPILE = "-Wno-error";
> +  doCheck = true;
> +  checkPhase = ''
> +    make test
> +  '';
> +  checkInputs = [ cmocka hexdump setuptools ];

python2.pkgs.setuptools
