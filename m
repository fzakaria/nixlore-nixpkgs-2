From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeBinaryWrapper: create binary wrappers
Date: Wed, 23 Sep 2020 17:45:09 +0000
Message-ID: <95569.c697774909@nixpkgs.nixlore.dev>
In-Reply-To: <95569@nixpkgs.nixlore.dev>
References: <95569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95569#issuecomment-697774909
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved the code into a flake at https://github.com/FRidh/make-binary-wrapper. We can of course still package it here as well. Will need to update this PR then.

> Do you have a reference to where you set that (and why)?

In a derivation using  `buildPythonPackage` we set `sys.argv[0]` to the absolute path of the executable. We do this by injecting a piece of code. This is part of `wrapPython`.

In a  `python.buildEnv` (and `python.withPackages`) derivation we need to wrap the existing executables. I thought we set `sys.argv[0]` in `sitecustomize.py` (`pkgs/development/interpreters/python/sitecustomize.py`) through an environment variable, but turns out I am wrong. We set only `sys.executable` and `sys.prefix`. This part really needs to be revised but that's another topic.
