From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghdl: fix llvm backend, add passthru.tests
Date: Fri, 23 Oct 2020 17:15:27 +0000
Message-ID: <101423.rc511026158@nixpkgs.nixlore.dev>
In-Reply-To: <101423.patch.123ec3463804@nixpkgs.nixlore.dev>
References: <101423@nixpkgs.nixlore.dev> <101423.patch.123ec3463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101423#discussion_r511026158
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghdl/test-simple.nix b/pkgs/development/compilers/ghdl/test-simple.nix
> @@ -0,0 +1,28 @@
> [...]
> +  nativeBuildInputs = [ ghdl ];
> +  buildCommand = ''
> +        if [[ "${ghdl.pname}" = "ghdl-llvm" ]]; then
> +          ghdlcmd=.ghdl-wrapped  # avoid nested call of stdenv/setup
> +        else
> +          ghdlcmd=ghdl
> +        fi
> +        cp ${./.}/simple.vhd ${./.}/simple-tb.vhd .

By using `${./.}`, the test derivation depends on every file in this directory causing the test to need a rebuild even for whitespace changes in the `.nix` files. You should use `${./simple.vhd}`, e.g.:

    cp ${./simple.vhd} simple.vhd
    cp ${./simple-tb.vhd} simple-tb.vhd

The same applies to `expected-output.txt`.
