From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Mon, 15 Feb 2021 17:16:23 +0000
Message-ID: <108562.c779357110@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#issuecomment-779357110
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I meant by "tests" is just running an octave interpreter with those packages available, and testing a few examples from these packages' docs - very manual, not necessarily putting it into the Nix expressions.

With Octave 6.x a new command `pkg test <package name>`, or `pkg("test", "package-name")`. was created. It runs all the tests in a package's test suite.
This test suite is included when the author of the package is writing it, so it tests most major functionalities (some packages have lackluster testing suites, but that's a different issue).

The "script" to test all packages currently installed into this Octave environment.
It also renames the default `fntests.log` to `<pkg-name>-fntests.log`. This file is placed in `$PWD`.
```octave
pkgs = pkg ("list");
for pkgNum = 1:numel (pkgs)
  thisPkg = pkgs{pkgNum}.name % Grab the name of the package
  pkg ("load", thisPkg) % Ensure package is loaded into Octave
  pkg ("test", thisPkg) % Test the package
  rename ("fntests.log", strcat (thisPkg, "-fntests.log"))
endfor
```
