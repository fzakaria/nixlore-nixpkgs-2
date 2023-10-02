From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfft: init at 3.5.3
Date: Mon, 02 Oct 2023 03:05:20 +0000
Message-ID: <257443.rc1342250519@nixpkgs.nixlore.dev>
In-Reply-To: <257443@nixpkgs.nixlore.dev>
References: <257443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257443#discussion_r1342250519
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nfft/default.nix b/pkgs/development/libraries/nfft/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  configureFlags = [
> +    "--enable-all"
> +    "--enable-openmp"
> +    "--enable-portable-binary"
> +  ];
> +  buildInputs = lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
> +  propagatedBuildInputs = [ fftw ];
> +  doCheck = true;

Nit: Could space these out
```suggestion
  preConfigure = ''
    bash bootstrap.sh
  '';
  
  nativeBuildInputs = [
    autoconf
    automake
    cunit
    libtool
  ];
  
  configureFlags = [
    "--enable-all"
    "--enable-openmp"
    "--enable-portable-binary"
  ];
  
  buildInputs = lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
  
  propagatedBuildInputs = [ fftw ];
  
  doCheck = true;
```
