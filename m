From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardization & Documentation of Package Compilation Options
Date: Mon, 01 Nov 2021 09:50:27 +0000
Message-ID: <143860.c956085489@nixpkgs.nixlore.dev>
In-Reply-To: <143860@nixpkgs.nixlore.dev>
References: <143860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143860#issuecomment-956085489
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the inconsistencies like `withSomething` vs `somethingSupport` are the issue. The real problem is that there is no way to tell which arguments are options, the reason why you still have to view the source to discover them.
I've seen two proposal so far:
1. Bringing back [nixpkgs.config](https://github.com/NixOS/nixpkgs/pull/56227) by defining shared options like `pulseaudioSupport`, `guiSupport` that affect all packages and possibly by defining all options through it.
2. Making packages [modules](https://av.tib.eu/media/50717), instead of plain functions. This way a package can export its options in a discoverable and customisable way, exactly like in NixOS.

Both will be a monumental effort: literally tens of thousands of packages needs to be changed (only counting Nixpkgs). Option 2 will also likely be a breaking change to be implemented in Nix, so you can imagine it will be more challenging.

I don't know what's the status of option 2, but option 1 stalled. Since this is a big deal, any attempts at solving it should really go through an RFC process: spread the word among maintainers, gather consensus, plan an execution strategy, etc.
