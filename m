From: "luiswirth" <luiswirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Mon, 07 Aug 2023 16:34:49 +0000
Message-ID: <179713.rc1286134813@nixpkgs.nixlore.dev>
In-Reply-To: <179713.rc1246876570@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev> <179713.rc1246876570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#discussion_r1286134813
X-GitHub-Login: luiswirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/openocd-rp2040/default.nix b/pkgs/development/embedded/openocd-rp2040/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "openocd-rp2040";
> +  version = "0.11.0";
> +  src = fetchgit {
> +    url = "https://github.com/raspberrypi/openocd";
> +    rev = "228ede43db3665e470d2e518730de013a8c74411";
> +    sha256 = "sha256-NrN01BdkLlM9nHilpOSarJvlDWFCVMVInLP/l7GoCIc=";
> +    leaveDotGit = true;

I'm unable to remove `leaveDotGit`.
```
Setting up submodules
fatal: not a git repository (or any of the parent directories): .git
error: builder for '/nix/store/jvz4qr7nad375lm3iq5fpgrck0i826vg-openocd-rp2040-0.12.0.drv' failed with exit code 128;
       last 10 log lines:
       > configure.ac:42: installing 'build-aux/config.guess'
       > configure.ac:42: installing 'build-aux/config.sub'
       > configure.ac:19: installing 'build-aux/install-sh'
       > configure.ac:19: installing 'build-aux/missing'
       > Makefile.am: installing './INSTALL'
       > Makefile.am: installing 'build-aux/depcomp'
       > Makefile.am:26: installing 'build-aux/mdate-sh'
       > Makefile.am:26: installing 'build-aux/texinfo.tex'
       > Setting up submodules
       > fatal: not a git repository (or any of the parent directories): .git
```
