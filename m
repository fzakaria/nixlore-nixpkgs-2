From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add api version for automation tools
Date: Wed, 11 Nov 2020 11:50:52 +0000
Message-ID: <103401.c725379729@nixpkgs.nixlore.dev>
In-Reply-To: <103401@nixpkgs.nixlore.dev>
References: <103401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103401#issuecomment-725379729
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build functions depend on the Python-specific hooks as well as the `stdenv`, which are many pieces of code, some that are hardly used. Doing it that thoroughly is not realistic, or at least, I would say then, it is not public/stable.

Looking back, there are changes every year or so, one bigger than the other. In the last two years or so that has been regarding the introduction of build backends, the rewrite to hooks where options were renamed, and how e.g. `python.withPackages` behaves.

For 21.03 there is this change, but we will also likely need to change `format` to default to `pyproject` which will also be breaking. Then there is the part that I intend to get in changing how we do our wrapping.

To be honest, I think it is much more realistic to rely on NixOS version. In unstable, you just don't know how it looks. We are not a rolling distro after all.
