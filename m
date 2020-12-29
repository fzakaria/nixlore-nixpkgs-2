From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules-closure.sh: rewrite to use modinfo
Date: Tue, 29 Dec 2020 14:21:51 +0000
Message-ID: <107871.c752093791@nixpkgs.nixlore.dev>
In-Reply-To: <107871@nixpkgs.nixlore.dev>
References: <107871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107871#issuecomment-752093791
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding a different language: I'm not sure a bash-free build would sell well since you lose stdenv, but I'm all for writing a different-language script to do the actual logic and using it from the bash builder (like for configuring the kernel, where the logic happens in perl).
> 

Actually an interpreted language is probably not a good idea here, since this code will run locally on almost every NixOS machine, so the interpreter would effectively slip into the runtime closure. I would be quite happy to write this external program in, say haskell, but I am not quite sure if people are willing to have `ghc` in the build time closure of (a minimal) NixOS (even if it doesn't need to run on every machine).

> > there are no cycles in the module dependency graph
> 
> That should be a safe assumption: modules can't be loaded if their dependencies aren't loaded yet.

Thats good to know! I noticed that it won't help as much as I initially thought though, because two modules still can depend on a common one, so the undirected graph may (and likely will) still have cycles. So we still need to either track seen modules, or accept that we visit nodes several times, which is bad performance wise.
