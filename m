From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.prefect: init at 2.14.13
Date: Sat, 06 Jan 2024 04:44:41 +0000
Message-ID: <260496.c1879547709@nixpkgs.nixlore.dev>
In-Reply-To: <260496@nixpkgs.nixlore.dev>
References: <260496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260496#issuecomment-1879547709
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still something funky going on with `pkgs/top-level/python-packages.nix` across the commits. Each commit should only add its lines to that file.

I tried to get this going but it turns out that Prefect likes to shell back out to a new Python interpreter to do stuff like run the server. This means that e.g. `/nix/store/<x>-prefect-2.4.13/bin/prefect server start` dies with an error. It has to be run in a shell environment so all the propagatedBuildInputs are available. This is an unfortunate problem and I'm not sure I would support merging with this flaw.

The derivation probably needs to be split up so that the module and the CLI are separate things. [This](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function-topythonapplication-function) and/or [this](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#pythonbuildenv-function-pythonbuildenv-function) will possibly help. You could remove `bin/prefect` from the module build (and possibly unneeded dependencies, though maintaining that list could be annoying) and then add a flag to keep it like [here](https://github.com/NixOS/nixpkgs/blob/338a8dc6c108e5cae1e2d24dc131bdef4f6e24c1/pkgs/by-name/co/controku/package.nix#L3).

The good news is that once I figured out it needed to be run in a shell, I was able to start the server, have it connect to SQLite (I did get some "database locked" errors which seemed harmless), start a worker, then run a simple flow and have everything work. So we're pretty close!
