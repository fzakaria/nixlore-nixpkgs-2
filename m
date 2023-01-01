From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation.installPhase fails without a Makefile
Date: Sun, 01 Jan 2023 19:48:15 +0000
Message-ID: <208625.c1368518266@nixpkgs.nixlore.dev>
In-Reply-To: <208625@nixpkgs.nixlore.dev>
References: <208625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208625#issuecomment-1368518266
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with FRidh. At some point a null derivation should fail, and failing to install is natural. I don't agree with having the default to be to copy the input directly to the output as in most scenarios that would be the result of an error in the derivation. Adding a simple install phase to create the output and copy the input to it is not hard if it is what you really need.

There are other builders which have simpler behavior. For the specific case you illustrate, have you looked at the [trivial builders](https://nixos.org/manual/nixpkgs/stable/#chap-trivial-builders), in particular `writeShellScriptBin`?

Build systems other than `make` do have hooks to customize the `installPhase` so that `dontInstall = true` is actually very rare in nixpkgs. For example, `buildPythonPackage` will (more or less) run `python setup.py install` instead of `make install`. A quick grep shows it's in 0.2% of files in nixpkgs, mostly in test-specfic derivations and the build system definitions themselves.
