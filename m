From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riscv-gnu-toolchain-*: init at 2023.01.04
Date: Thu, 02 Feb 2023 14:41:11 +0000
Message-ID: <214185.rc1094620544@nixpkgs.nixlore.dev>
In-Reply-To: <214185.patch.2542e05220fd@nixpkgs.nixlore.dev>
References: <214185@nixpkgs.nixlore.dev> <214185.patch.2542e05220fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214185#discussion_r1094620544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/riscv-gnu-toolchain/default.nix b/pkgs/development/compilers/riscv-gnu-toolchain/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  preConfigure = "patchShebangs .";
> +
> +  src = fetchFromGitHub {
> +    owner = "riscv-collab";
> +    repo = "riscv-gnu-toolchain";
> +    rev = version;
> +    hash = "sha256-PXPQ/ho+fOudZRErnyQZTVFdceWGBF+geo+3y0tkNm4=";
> +  };

```suggestion

  src = fetchFromGitHub {
    owner = "riscv-collab";
    repo = "riscv-gnu-toolchain";
    rev = version;
    hash = "sha256-PXPQ/ho+fOudZRErnyQZTVFdceWGBF+geo+3y0tkNm4=";
  };

  nativeBuildInputs = [ autoconf automake flock curl python3 gawk bison flex texinfo gperf ];
  buildInputs = [ libmpc libtool expat.dev gmp.dev mpfr.dev zlib ];
  hardeningDisable = [ "format" ];

  patches = [ ./nodotgit.patch ];
  configureFlags = [
    "--with-arch=${isa}"
  ]
  ++ srcFlags
  ++ lib.optional withLinux "--enable-linux";

  preConfigure = "patchShebangs .";
```

Can we be more specific with files need patching? Maybe some directory?

Why do we need curl in PATH? We cannot download things anyway.

I think we can drop the .dev suffix in buildInputs.

Also patching should be done in postPatch if possible.
