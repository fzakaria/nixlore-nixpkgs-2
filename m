From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Mon, 21 Aug 2023 21:44:34 +0000
Message-ID: <250416.c1687086858@nixpkgs.nixlore.dev>
In-Reply-To: <250416@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#issuecomment-1687086858
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any suggestions for debugging the splicing? E.g. how/where can I inspect `__spliced`?

You can browse in the repl. Be aware that only cross package sets are spliced:
```
❯ nix repl --file .                                                
Welcome to Nix 2.17.0. Type :? for help.

Loading installable ''...
Added 20065 variables.
nix-repl> pkgsCross.aarch64-multiplatform.__splicedPackages.texlive.bin.core.__spliced
{ buildBuild = «derivation /nix/store/i28q1gbv0nn98qqq9zz1j13aqgdgwc3g-texlive-bin-2022.drv»; buildHost = «derivation /nix/store/i28q1gbv0nn98qqq9zz1j13aqgdgwc3g-texlive-bin-2022.drv»; buildTarget = «derivation /nix/store/i28q1gbv0nn98qqq9zz1j13aqgdgwc3g-texlive-bin-2022.drv»; hostHost = «derivation /nix/store/fr90pyv3nw1ngv3yaaycwa3bwdfnrg8c-texlive-bin-aarch64-unknown-linux-gnu-2022.drv»; hostTarget = «derivation /nix/store/fr90pyv3nw1ngv3yaaycwa3bwdfnrg8c-texlive-bin-aarch64-unknown-linux-gnu-2022.drv»; }

nix-repl> 
```

No idea how to debug infinite recursion though. I just noticed that currently cross-compilation of texlive.bin.core's dependency libavif is broken, so we cannot really test it anyway, but what I've done at least instantiates.
