From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package SILE with a different Lua interpreter
Date: Sat, 18 Sep 2021 13:22:08 +0000
Message-ID: <138420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138420
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paging @doronbehar, I'm extricating [this bit of discussion](https://github.com/sile-typesetter/sile/pull/1231#discussion_r711568898) from that already over-worked thread:

> BTW would you like to add packages of sile built with different lua versions? Currently Nixpkgs defaults to lua 5.2.

I've actually meant to ask about this. Frankly Lua 5.2 is an odd choice, and I would suggest the default should be Lua 5.4.

SILE itself is painstakingly tested to function with any of Lua 5.1, 5.2, 5.3, or 5.4. We would love to use the feature set of 5.4 by default because it offers a lot more flexibility, but that would leave LuaJIT out of the picture. LuaJIT being *shockingly* faster it makes sense to keep that option open for people. One we cover 5.1-ish compatibility, 5.2 and 5.3 support kind of fall into place with no extra work required. This has been good because:

* 5.2 is the default on old Ubuntu LTS releases.
* 5.3 is the default baked into Pandoc.

All that to say 5.2 is fine as far as SILE is concerned, but it may *not be* fine with end users. Any functions they write, libraries they use for their projects, etc. must match the interpreter SILE chose to use, not the one they happen to have setup their documents for.

For example I have a private library of functions I use for some projects that is Lua 5.3/5.4 only. I mostly use Arch Linux for those projects, but it is worth noting that I could not render those projects at all using a Nix packaged SILE.

I would suggest offering a 5.4 option (if such options are easy to provide) would be a nice touch. A LuaJIT offering would be interesting too. This does come with downsides (e.g. SILE's built in stack trace functionality to identify the exact location of errors is people's documents doesn't work) and hence it is not the default, but the speed is hard to turn up one's nose at.

If Lua 5.2 is the default provided to Nix users when they ask for other Lua dependencies, then it does make sense to keep it as the default for SILE too.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138420
