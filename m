From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 21 Dec 2020 19:38:24 +0000
Message-ID: <100655.c749160359@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-749160359
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently on vacation, taking a much-needed break from Steam. I haven't forgotten about NixOS, and there are several changes in the pipeline that could help - but resources are limited, so please be patient.

Happy holidays then!

> > is there way for you all to publish what libraries and library versions you expect to be present in the bwrapped namespace? And then allow for a way to disable containerization and inherit from the environment?
> 
> Not in a way that's supportable in the long term.

Understandable.

> It looks as though NixOS is replicating the `scout` `LD_LIBRARY_PATH` Steam Runtime from first principles, similar to Arch Linux's "native Steam Runtime"

We do provide an option for that, but it is not the default, and I don't believe many people use it that way.

In fact, what we do by default is very similar to how pressure vessel works, we create a bwrap environment and unpack the upstream Valve Scout runtime into it, with a few updated packages because many games depend on libraries newer than what Scout provides (and a couple other hacks.)

Nix also provides a mechanism for using this bwrap environment to run non-Steam apps and games that expect a more traditional environment, but which we are unable to support because they're niche and unredistributable.

I wonder if it might be worth it in the long run to drop our bwrap environment entirely and ship a (possibly modified but hopefully upstreamable) pressure-vessel itself instead, then you'd only need to support pressure-vessel-in-pressure-vessel. That way we become a downstream consumer for pressure-vessel in the same way that we consume Scout now.

What would be the easiest way to start hacking on pressure vessel?
