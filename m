From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules-closure.sh: rewrite to use modinfo
Date: Tue, 29 Dec 2020 18:41:08 +0000
Message-ID: <107871.c752199491@nixpkgs.nixlore.dev>
In-Reply-To: <107871@nixpkgs.nixlore.dev>
References: <107871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107871#issuecomment-752199491
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That said, I'm not sure I understand how it would get into the runtime closure? After all, it's only used within the derivation, and the derivation's output (modules closure) certainly shouldn't have any references to the interpreter.

Well formally speaking its not in the runtime closure, but since most people build their `initrd` on the system itself, they will need the interpreter.

> > which is bad performance wise.
> 
> I think this is premature optimisation, module closure generation (a) doesn't happen that often, and (b) is still going to be orders of magnitude faster than other steps that usually happen at the same time, e.g. evaluating the system config. Though I don't think tracking seen modules would be too hard?

Its already implemented actually, I was thinking about dropping it to simplify the code.
