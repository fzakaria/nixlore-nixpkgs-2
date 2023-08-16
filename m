From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpulsar: 2.10.2 -> 3.5.0, pythonPackages.pulsar: init at 3.4.1
Date: Wed, 16 Aug 2023 16:20:55 +0000
Message-ID: <243288.c1680910427@nixpkgs.nixlore.dev>
In-Reply-To: <243288@nixpkgs.nixlore.dev>
References: <243288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243288#issuecomment-1680910427
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run OSX with an M2 processor.

I ran `nix-build -E 'with import <nixpkgs> { }; callPackage ./default.nix { }'` on `pkgs/development/libraries/libpulsar/` and it works just fine on OSX

But I can't seem to get the python-module to build `pkgs/development/python-modules/pulsar/`
The command I tried was `nix-build -E 'with import <nixpkgs> {}; pkgs.python3Packages.callPackage ./default.nix {}'`

I was also able to try `nix-build -E 'with import <nixpkgs> {}; pkgs.python3Packages.callPackage ./default.nix {libpulsar=(callPackage ../../libraries/libpulsar/default.nix {});}'` and at least ensure the right libpulsar library is being used, but I still get error's on OSX.

However, as long as the branch conflicts are fixed, and others have successfully built the python module, I'm willing to give it the go ahead from my end.
