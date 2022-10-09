From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: "infinite recursion encountered" if config.checkMetaRecursively
Date: Sun, 09 Oct 2022 10:59:49 +0000
Message-ID: <193296.c1272515995@nixpkgs.nixlore.dev>
In-Reply-To: <193296@nixpkgs.nixlore.dev>
References: <193296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193296#issuecomment-1272515995
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a few greps in order to get a feeling for how this attribute is used, and was greeted with the usual chaotic inconsistency:

- `withValgrind ? lib.meta.availableOn stdenv.hostPlatform valgrind`
- `withValgrind ? lib.meta.availableOn stdenv.hostPlatform valgrind-light && !valgrind-light.meta.broken`
- `valgrindSupport ? !stdenv.isDarwin && lib.meta.availableOn stdenv.hostPlatform valgrind`
- `withValgrind ? valgrind-light.meta.available`

Then I looked at the `lib.meta.availableOn` implementation and it should be equivalent to the output of `checkMeta` but (a) only checking for platforms and not for other evaluation issues and (b) without the possibility to opt-in via configuration. It kind of feels like `lib.meta.availableOn` should replaced in favor of `meta.available`, but I'm not ready to jump into that rabbit hole yet …

But given what I've seen so far, I am in favor of always doing the recursive check in `meta.available` and removing the configuration option. I am not worried about big performance hits, but a quick benchmark should be performed nevertheless for good measure and to appease potential critics.

The `valid` attribute from `checkMeta` is currently not exposed, this could be added however. Note that `checkMeta` currently produces a Yes/No/Warn tri-state, we only want to expose a boolean though (Warn => true).

Regarding the recursion check, instead of removing the attribute from the set I suggest removing the type check: `available = bool // { check = _: true; };`. This should have the same effect as your solution right now (the available attribute not being evaluated prematurely), but should be more compatible with potential future type checking improvements.
