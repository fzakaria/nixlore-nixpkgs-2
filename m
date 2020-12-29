From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules-closure.sh: rewrite to use modinfo
Date: Tue, 29 Dec 2020 16:51:38 +0000
Message-ID: <107871.c752156296@nixpkgs.nixlore.dev>
In-Reply-To: <107871@nixpkgs.nixlore.dev>
References: <107871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107871#issuecomment-752156296
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Actually an interpreted language is probably not a good idea here, since this code will run locally on almost every NixOS machine, so the interpreter would effectively slip into the runtime closure.

We already require perl in the runtime closure since a number of core nixos utilities (e.g. the /etc/passwd generator script) are written in perl, and python is in the closure of any system using grub (dependency via libzfs) or systemd-boot (boot menu generator script is written in python). That said, I'm not sure I understand how it would get into the runtime closure? After all, it's only used within the derivation, and the derivation's output (modules closure) certainly shouldn't have any references to the interpreter.

Hard agree on not pulling ghc in though. :)

>which is bad performance wise.

I think this is premature optimisation, module closure generation (a) doesn't happen that often, and (b) is still going to be orders of magnitude faster than other steps that usually happen at the same time, e.g. evaluating the system config. Though I don't think tracking seen modules would be too hard?
