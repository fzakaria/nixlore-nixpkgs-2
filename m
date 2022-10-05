From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs#poetry is broken at nixpkgs-unstable
Date: Wed, 05 Oct 2022 18:50:50 +0000
Message-ID: <193657.c1268820857@nixpkgs.nixlore.dev>
In-Reply-To: <193657@nixpkgs.nixlore.dev>
References: <193657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193657#issuecomment-1268820857
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As can be read in the commit message, with 13bb0f49f7afe8296452d70e7782ac1d67b064da `setuptools` will not always be included in every package. That meant many expressions had to be fixed.

The `poetry` attribute, which is also used by `poetry2nix`, uses `poetry2nix` to build itself. `poetry2nix` uses the Nixpkgs `buildPythonPackage`. Because `setuptools` is not included everywhere, this meant basically all `poetry2nix` projects in Nixpkgs got broken as well.

In https://github.com/nix-community/poetry2nix/pull/736 a good solution is proposed. A quick work-around would be to always include `setuptools` in `buildPythonPackage` used by `poetry2nix`.
