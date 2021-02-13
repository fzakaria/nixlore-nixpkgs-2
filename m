From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Sat, 13 Feb 2021 02:15:41 +0000
Message-ID: <93327.c778546569@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-778546569
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've resigned myself to using lazamar's tool ([TLDR link](https://github.com/NixOS/nixpkgs/issues/9682#issuecomment-658424656), also [his full explaination](https://lazamar.github.io/download-specific-package-version-with-nix/)) until I can find a replacement for nixpkg. If that^ (the "bob's repo" example above) kind of a system was implmented I'd be interested.

### But until then, my recommendation to others is
 ~~`Turn Back; Here be Dragons`~~
 2022 update: `Come back in 5 years, when Flake-Packages are stable`

**What changed my opinion?**  *I read the nixpkg source code*

I spent several weeks, but it only takes 30 seconds to find the 3+ year old `FIXME`'s, `TODO`'s, and commented out code because they're all over the place. I didn't think functional code could be this convoluted, but there's enough spaghetti execution to choke a whale--there's literally intentionally-invalid code acting as a means of control flow. There's dynamic OS-specific execution thats about as pure as Somilia's drinking water, no naming standards, no formatting standards, no calling conventions, no seperation of builtin/essential packages from misc junk that doesn't even build on the systems it says it supports.

By itself, all of that is fine; I've got repos messy enough to choke whales too. The problem starts with nixpkg portraying itself as "stable pure reliable" when its not. And I can tolerate that too; this is open source software, and effectively all of us contribute to open source code out of good intentions, even if we fall short. The root reason for me is; the maintainers seem indifferent to disscussions around fixing foundational problems that totally undermine reliability/stability/purity. How can I possibly care about  the new flakes system when there isn't even a canonical name/version for packages? **`this (original) issue was opened in 2015`**, its not fixable without a major PR/rewrite. I thought if I learned the system I could create a wrapper to make it usable & stable, but at this point I don't even think a fork of nixpkg could save it.

The `issue with a particular package ? => just create an issue on the package manager (nixpkg) repo`
and `want to publish a tiny update to your package? => you need a PR against nixpkg directly`
were just nails in the coffin below the flashing "this is un-maintenable/un-scaleable" sign 😕

It would be easier for me to start from scratch than it would be for me to contribute a makeshift solution better than Lazamar's.
