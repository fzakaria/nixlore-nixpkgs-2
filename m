From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix gets "infinite recursion encountered" on typo in cabal name
Date: Fri, 02 Dec 2022 12:26:36 +0000
Message-ID: <203555.c1335162166@nixpkgs.nixlore.dev>
In-Reply-To: <203555@nixpkgs.nixlore.dev>
References: <203555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203555#issuecomment-1335162166
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cabal2nix` is working as intended here: It sees an unsatisfied dependency on `html-conduit-demo-a` because you mistyped the package's `name`, so it is declared as a build input. Since you then bind the `cabal2nix`-based derivation to the correct name, it will depend on itself. The error message is relatively clear for Nix's standards: `infinite recursion` plainly means that something depends on itself in some shape or form.

I don't see any reasonable way to prevent anyone from doing this to yourself, short of doing a levenshtein comparison on `name` and all `build-depends` which is unreasonable (especially since this is a _very_ specific and rare problem, since it specifically depends on only mistyping the package `name`). I can understand that the end result is a bit confusing, but I guess that is mostly unfortunate.

Since the issue would be very apparent when using `cabal-install` to build the project, I'm inclined to think that we don't need to do anything. It is unreasonable that `cabal2nix` should do something useful in the face of malformed cabal files, as it is mostly intended for converting existing, known to be good cabal files.

If you have any other ideas how to improve the error caused or have any questions, feel free to comment below.
