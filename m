From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation.installPhase fails without a Makefile
Date: Sun, 01 Jan 2023 21:59:55 +0000
Message-ID: <208625.c1368544750@nixpkgs.nixlore.dev>
In-Reply-To: <208625@nixpkgs.nixlore.dev>
References: <208625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208625#issuecomment-1368544750
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By a null derivation, I mean one that doesn't do anything.

As in no `build` phase? Or would you consider a bunch of bash, python, and perl scripts with dependencies (`buildInputs`) that have to be copied into `$out/bin/` also "not doing anything"?

> If it just has a source input and name and no phases run, then it can pretty much just be replaced by the source input and there's no point involving `mkDerivation` at all (modulo `unpackPhase`).

How would that work? I'm new to `nix` and still learning. `derivation` still needs to put something into `$out` in order to work

> The job of the installPhase is to create the final output, so having it be the one to die noisily instead of an earlier phase makes the most sense. **Having a fallback which just copies the input to the output would mean that this case succeeds but nothing useful happens.**

I disagree here, because copying is useful (it's the entire goal of the step). `make install`'s goal is to copy the compiled binaries and relevant assets to a configured prefix. In this case the prefix is often `$out`. In the simplest case, it's just a single `cp`. 
Additionally, there are other phases that occur after e.g the [fixup phase](https://nixos.org/manual/nixpkgs/stable/#ssec-fixup-phase) which includes `patchShebang`, `patchelf`, and others, so it is indeed not the final output.

> But the behavior and philosophy of the standard build environment is pretty explicitly documented in the [relevant chapter](https://nixos.org/manual/nixpkgs/stable/#chap-stdenv) of the Nixpkgs manual.

I really do not find that helpful documentation. It's a huge chapter that starts with 

>> The standard build environment in the Nix Packages collection provides an environment for building Unix packages that does a lot of common build tasks automatically. In fact, for Unix packages that use the standard `./configure; make; make install` build interface, you don’t need to write a build script at all; the standard environment does everything automatically.

For the first two, common tasks that may deviate from the "standard" `./configure; make; make install` fallbacks are provided, but for the last, common, and simplest step (copying build output to the destination), there's no fallback nor is it explicitly documented that there is no fallback.
