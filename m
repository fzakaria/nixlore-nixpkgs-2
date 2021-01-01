From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When specifying leaveDotGit within fetchFromGitHub, it fails with an error unless fetchSubmodules is also set.
Date: Fri, 01 Jan 2021 22:43:11 +0000
Message-ID: <107556.c753399421@nixpkgs.nixlore.dev>
In-Reply-To: <107556@nixpkgs.nixlore.dev>
References: <107556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107556#issuecomment-753399421
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Patch the CMake to not check with git, and provide the revision manually via a nix variable for every update (brittle, and I doubt the author would be happy about that, considering that he's going out of his way to ensure that the code that contributes to the project is not changed in someway).

How does it detect the revision? It's likely calling `git rev-parse HEAD` or something like it.
The easier option, in that case, it to simply put a fake git command in the build inputs that just prints the current revision. Incidentally, I did this only a few days ago, you can take a look here: [coreboot.nix#L65](https://maxwell.ydns.eu/git/rnhmjoj/nixboot/src/branch/master/coreboot.nix#L65).
