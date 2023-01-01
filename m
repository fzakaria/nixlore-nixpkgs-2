From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation.installPhase fails without a Makefile
Date: Sun, 01 Jan 2023 20:53:47 +0000
Message-ID: <208625.c1368532290@nixpkgs.nixlore.dev>
In-Reply-To: <208625@nixpkgs.nixlore.dev>
References: <208625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208625#issuecomment-1368532290
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By a null derivation, I mean one that doesn't do anything. If it just has a source input and name and no phases run, then it can pretty much just be replaced by the source input and there's no point involving `mkDerivation` at all (modulo `unpackPhase`).

The job of the `installPhase` is to create the final output, so having it be the one to die noisily instead of an earlier phase makes the most sense. Having a fallback which just copies the input to the output would mean that this case succeeds but nothing useful happens. In the case of a derivation with e.g. a broken `make install`, the output would be filled up with build junk which is bad too.

The error message is indeed unhelpful. But the behavior and philosophy of the standard build environment is pretty explicitly documented in the [relevant chapter](https://nixos.org/manual/nixpkgs/stable/#chap-stdenv) of the Nixpkgs manual.
