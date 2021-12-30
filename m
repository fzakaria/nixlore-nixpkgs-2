From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Thu, 30 Dec 2021 17:16:39 +0000
Message-ID: <119719.c1003115136@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#issuecomment-1003115136
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dotlambda I am a noob bystander and have no idea why the things you point out are issues. Would you mind going into a bit more detail on why this approach isn't good?

`pythonPackages.seahub` can't use `python3Packages` cause that would mean it always uses whatever version of Python `python3` currently refers to. Try instantiating `python38Packages.seahub` as well as `python39Packages.seahub` and you'll get the same result.
In fact seahub doesn't provide anything that could be used like `import seahub` so it doesn't belong in the Python package set.

`pysearpc` and `seaserv` apparently can be imported as Python modules, but they need to be passed the correct version of Python if they are supposed to be included in `pythonPackages`.

Commit messages for Python packages start with e.g. `python3Packages.seahub`.

See https://nixos.org/manual/nixpkgs/unstable/#python if you want to know more.
