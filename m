From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Mon, 17 May 2021 06:58:42 +0000
Message-ID: <123323.c842060077@nixpkgs.nixlore.dev>
In-Reply-To: <123323@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#issuecomment-842060077
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I can remove the format and only include the hooks. But then also I'd need to make a package for the conda buildInputs equivalent to the manylinuxXPackages.

In general I'm not a fan of shifting more work to the user. I also think that installing manylinux wheels is still too complicated.
I even would have proposed to create a format `manylinux` that has everything on board.

Why exactly do you want to get rid of the formats? If your motivation is to reduce complexity in `mk-python-derivation.nix`, we could offload the logic into individual builders like: `buildPythonManylinuxPackage` or `buildPythonCondaPackage`.
