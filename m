From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid setuptools_scm
Date: Thu, 23 Jul 2020 14:13:39 +0000
Message-ID: <93688.c663031354@nixpkgs.nixlore.dev>
In-Reply-To: <93688@nixpkgs.nixlore.dev>
References: <93688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93688#issuecomment-663031354
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In [protontricks](https://github.com/NixOS/nixpkgs/blob/84cf00f98031e93f389f1eb93c4a7374a33cc0a9/pkgs/tools/package-management/protontricks/default.nix#L25) & [pytest-datadir](https://github.com/NixOS/nixpkgs/blob/29062cec8d214013a8e1f944d16e32c36294e0d0/pkgs/development/python-modules/pytest-datadir/default.nix#L20), I've used `SETUPTOOLS_SCM_PRETEND_VERSION`. Maybe it would make sense to add a setup hook to `setuptools_scm` to automatically set this?

Anything that requires `setuptools_scm` would have to specify it in `nativeBuildInputs` if it's not there already, since python packages use `strictDeps` by default.
