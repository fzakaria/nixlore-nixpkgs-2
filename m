From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Start to break up static overlay
Date: Mon, 21 Dec 2020 00:19:28 +0000
Message-ID: <107238.c748693979@nixpkgs.nixlore.dev>
In-Reply-To: <107238@nixpkgs.nixlore.dev>
References: <107238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107238#issuecomment-748693979
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there's definitely a benefit to putting everything in one place - most maintainers don't know about static overlay so having lots of isStatic conditionals in their definitions will make them aware they need to test this. It also means we expect pkgsStatic to really be supported everywhere and it's more than just an after thought. I think we'll need to make sure Nixpkgs maintainers for these packages are okay with that extra burden.

@Ericson2314 Would you consider moving "isStatic" to "stdenv" instead of "stdenv.hostPlatform"? Conceptually, I think this is an important distinction because:

- "stdenv.hostPlatform" describes what ABI and toolchain we are using. You can never link packages from two different hostPlatform's together. But "static" / "shared" is much more flexible. You can always have some packages that are static and others that aren't but they link together fine. This hasn't been explored much, but I think it's important to leave this open especially with things that need shared linking like GHC / Template Haskell.
- "stdenv" is where the stdenv adapter is applied, so it's a natural point to determine what our stdenv.mkDerivation is going to do. This would more clearly separate the stdenv toolchain from the crossSystem description.
- "crossSystem" should be limited to what's needed to make a cross toolchain (arch, vendor, kernel, environment, linker, compilers, etc.). That's the part of the stdenv that's special for cross-compiling. All other static logic can be shared with native compilation.
