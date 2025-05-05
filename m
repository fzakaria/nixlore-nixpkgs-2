From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Mon, 05 May 2025 21:45:39 +0000
Message-ID: <234651.c2852410965@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2852410965
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My critique of "build helper" is sort of pedantic, but here it is. This is likely the wrong place to have the discussion, too, so I'd appreciate a redirect to a better place.

As a word, "helper" doesn't mean anything _specific_. It could be a binary, it could be a hook, it could be `//` adding more attributes into an attrset... anything that in any sense "helps" can be described as a "helper". So I'd prefer not to call something a helper if there is at all a more specific word.

As a word, "building" is what happens when a derivation is actually realized and instantiated. That's what [section 4.5 of the Nix manual](https://nix.dev/manual/nix/2.28/store/building), titled "Building", uses to describe the process.

Therefore, the derivation isn't in any sense a "build". It's a derivation, which when "built" will produce some set of outputs.

The word that the Nix manual uses for what `stdenv.mkDerivation` returns, as I read it, is "[derivation expression](https://nix.dev/manual/nix/2.28/glossary#gloss-derivation-expression)". It's an expression in the Nix language that yields a derivation. Simple enough.

As I read it, though, that's the combination of the Nix function **with its arguments**. That's the "derivation expression". So we need a word for the function that, when called with suitable arguments, is a "derivation expression". We could call these "derivation-returning functions", but that's quite general and a bit wordy. So, the best I can come up with is a "derivation constructor" -- some Nix function that, when called, "constructs" a derivation. The most simple "derivation constructor" would be `derivationStrict`. A mid-level one would be `stdenv.mkDerivation`. Something like `rustPlatform.buildRustApplication` would be at the high end of complexity. But they'd all be caught under this term.

So that's the argument, @fricklerhandwerk, both against using "build helper" as a name for these things and in favor of using "derivation constructor" for it.
