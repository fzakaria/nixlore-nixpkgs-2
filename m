From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: prevent propagating inputs and polluting user's PYTHONPATH
Date: Thu, 01 Jun 2023 11:48:28 +0000
Message-ID: <235123.c1571902346@nixpkgs.nixlore.dev>
In-Reply-To: <235123@nixpkgs.nixlore.dev>
References: <235123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235123#issuecomment-1571902346
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue has come up so unbelievably many times.

`nix-shell` is primarily for interactively working on a derivation. Hence setup hooks will be executed like they would in a regular `nix-build`. That means also Python's setup hook, which sets `PYTHONPATH` gets executed. And that causes problems when mixing multiple Python versions.

I don't want to go into this part entirely here, because it's complex, and possible solutions have been described, but it goes much wider than just Python.

This work-around, removing the propagation in case of applications, is acceptable and we do it more often. This is also why we have a separate `buildPythonApplication` (so in the future we could actually do this always) but that hasn't been implemented. It also isn't useful when people start using packages from the Python packages set (`buildPythonPackage`).

(IMO `mkShell` should have never been added to Nixpkgs. It advertises something it does not do. I typically wrap my applications in a `buildEnv` or symlink tree so hooks don't get executed.)
