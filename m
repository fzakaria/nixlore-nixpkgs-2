From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: always build documentation on Linux
Date: Wed, 05 Jul 2023 07:39:19 +0000
Message-ID: <233836.c1621207210@nixpkgs.nixlore.dev>
In-Reply-To: <233836@nixpkgs.nixlore.dev>
References: <233836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233836#issuecomment-1621207210
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The way it is now, apart from being broken, is that texlive is in `buildInputs` , making it a runtime dependency. I have placed texlive into `nativeBuildInputs`, making it a buildtime dependency.

Apparently the change somehow still made texlive a runtime dependency, blowing up the closure size of avrdude in comparison to the version in `nixos-23.05`:
```
❯ nix path-info --size --closure-size --human-readable --store https://cache.nixos.org /nix/store/s9wq2kd1r2qvxjkzli0nm0cys9ip7qqv-avrdude-7.1 /nix/store/jj4j4nrda65gd2b160zcx25pqm660z3c-avrdude-7.1
/nix/store/jj4j4nrda65gd2b160zcx25pqm660z3c-avrdude-7.1	   3.0M	 102.9M
/nix/store/s9wq2kd1r2qvxjkzli0nm0cys9ip7qqv-avrdude-7.1	   4.6M	   1.1G
```
This might be caused by the presence of the following thing is `share/doc/avrdude/avrdude.ps`:
```ps
%DVIPSCommandLine:
%+ /nix/store/s318zscx6grakbs8jsmx894cijspkg7x-texlive-combined-medium-2022-final/bin/dvips
%+ -o avrdude.ps avrdude.dvi
```
Maybe just drop the PostScript file, leaving just the PDF, DVI and HTML formats?
