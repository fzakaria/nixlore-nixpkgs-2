From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Thu, 05 Oct 2023 10:30:21 +0000
Message-ID: <257473.c1748620163@nixpkgs.nixlore.dev>
In-Reply-To: <257473@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#issuecomment-1748620163
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DerGuteMoritz I did another test, a looks good, thanks :)

Regarding the `let babashka-unwrapped = buildGraalvmNativeImage {...}`, I don't see a better way. I'd like to update `buildGraalvmNativeImage` to mimic the behavior of `mkDerivation`, so we could do something like  `buildGraalvmNativeImage (finalAttrs: ...)`, and remove the `let` binding and the `rec`, but that's something for the future. I'm adding it to my TODO list, but no promises.

Regarding rewriting the script in babashaka, I agree, better to do it on another PR. I want to mention that I have plans to work on some helpers to make easier to integrate babashka in nix derivations. Something similar to https://github.com/DeterminateSystems/nuenv but with babashka, I'd like to write complex derivations with Nix + Babahska, without any bash. Probably I'll start with it on https://github.com/jlesquembre/clj-nix, but if it's successful, I'd like to upstream it to nixpkgs.
