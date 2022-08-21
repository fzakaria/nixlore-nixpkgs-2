From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.cairo-lang: init at 0.9.1
Date: Sun, 21 Aug 2022 10:23:46 +0000
Message-ID: <187319.rc950822019@nixpkgs.nixlore.dev>
In-Reply-To: <187319.rc950777255@nixpkgs.nixlore.dev>
References: <187319@nixpkgs.nixlore.dev> <187319.rc950777255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187319#discussion_r950822019
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cairo-lang/default.nix b/pkgs/development/python-modules/cairo-lang/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  buildInputs = [ gmp ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  # There seems to be no test included in the ZIP release…
> +  doCheck = false;

We can, but it would change the whole build process as it uses CMake upstream with custom CMake modules to produce Python wheels, plus, I'm not sure it is very Nix-friendly (they invoke pip without any concern).
