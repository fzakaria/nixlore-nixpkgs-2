From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.janestreet: 0.15 -> 0.16
Date: Sat, 05 Aug 2023 21:38:42 +0000
Message-ID: <247022.c1666614858@nixpkgs.nixlore.dev>
In-Reply-To: <247022@nixpkgs.nixlore.dev>
References: <247022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247022#issuecomment-1666614858
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about that, you're right: more than a few packages are broken. I ran the following:
```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 247022"
<snip>
11 packages failed to build:
cmdstan comby coqPackages.coq-lsp coqPackages.serapi libbap ligo python310Packages.bap python310Packages.bap.dist python311Packages.bap python311Packages.bap.dist stanc

41 packages built:
acgtk advi alt-ergo beluga coccinelle coqPackages.coq-elpi coqPackages.hierarchy-builder coqPackages.mathcomp-algebra-tactics coqPackages.mathcomp-analysis coqPackages.mathcomp-classical coqPackages.mathcomp-infotheo coqPackages.trakt cvehound cvehound.dist dune-release easycrypt eff flitter flow framac fstar glsurf jackline liquidsoap ocamlfor
mat ocamlformat_0_19_0 ocamlformat_0_20_0 ocamlformat_0_20_1 ocamlformat_0_21_0 ocamlformat_0_22_4 ocamlformat_0_23_0 ocamlformat_0_24_1 ocamlformat_0_25_1 patdiff reason sail-riscv-rv32 sail-riscv-rv64 satysfi soupault wayland-proxy-virtwl why3
```
I am slowly going through failures and patching where viable. I think `bap` and dependencies are also failing in `master` as well, so I'll ignore those. I also think patching some of them (`stanc`, `ligo`) is a big effort and should be done upstream, in which case I'll try to provide previous (0.15) versions of libraries to their derivations.

I'm quite new to Nix, sorry about the failures again! Hate to waste reviewiers time.

Regarding #230267, I was made aware of this PR after I had submitted this one. As far as I can see, the goal is the same. Seems like it's been inactive for a while. If there's a way to retrofit that PR with changes in this one, I'm happy to do so.
