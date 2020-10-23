From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghdl: fix llvm backend, add passthru.tests
Date: Fri, 23 Oct 2020 17:18:25 +0000
Message-ID: <101423.rc511027730@nixpkgs.nixlore.dev>
In-Reply-To: <101423.patch.123ec3463804@nixpkgs.nixlore.dev>
References: <101423@nixpkgs.nixlore.dev> <101423.patch.123ec3463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101423#discussion_r511027730
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghdl/test-simple.nix b/pkgs/development/compilers/ghdl/test-simple.nix
> @@ -0,0 +1,28 @@
> [...]
> +        mkdir -p ghdlwork
> +        $ghdlcmd -a --workdir=ghdlwork --ieee=synopsys simple.vhd simple-tb.vhd
> +        $ghdlcmd -e --workdir=ghdlwork --ieee=synopsys -o sim-simple tb
> +        if [[ "${ghdl.pname}" = "ghdl-llvm" ]]; then
> +            ./sim-simple --assert-level=warning > output.txt
> +        elif [[ "${ghdl.pname}" = "ghdl-mcode" ]]; then
> +            $ghdlcmd -r --workdir=ghdlwork --ieee=synopsys tb > output.txt
> +        fi

This conditional should be checked at evaluation time.
