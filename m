From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python: don't use keep for hooks, so they will be spliced
Date: Wed, 26 Jul 2023 07:22:18 +0000
Message-ID: <228139.c1651123782@nixpkgs.nixlore.dev>
In-Reply-To: <228139@nixpkgs.nixlore.dev>
References: <228139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228139#issuecomment-1651123782
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me be totally honest here, I'm trying to remove setup hooks from nixpkgs -- starting from the `cc-wrapper` and `binutils-wrapper` which is where this whole mess begins.  #238069 is the first steps towards that.

The main reason why setup hooks exist is that there are pieces of data that get stuffed into `$out/nix-support` instead of in Nix attrsets.  Once that happens, you can't branch/select/switch on those values at eval time (without IFD of course).  When these values are used to compute other values, you get an "avalanche" of logic that gets forced out of the Nix eval language and into hideous gross piles of `bash`.

It turns out that 99% of this stuff is actually knowable at Eval time.  But you have to stop the avalanche before it starts.

That is my mission.

With all that said, @Artturin I appreciate your heroic efforts to tame the bash-monster, and we need these efforts.  I just wanted to explain why it's really hard for me to motivate myself to get a deep enough understanding of problems with this stuff on one hand when I'm putting a lot of effort into being able to get rid of it on the other.

It's also starting to look like I'm probably the only even-semi-qualified reviewer for a lot of this stuff.  I will give it a try.  Please keep pestering me.

I'm going to cherry-pick this into my local tree and rebuild my 100%-cross platforms (aarch64 and mips) overnight to see what breaks.
