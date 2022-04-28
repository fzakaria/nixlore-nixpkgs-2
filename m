From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: build wheels in separate derivation
Date: Thu, 28 Apr 2022 14:53:46 +0000
Message-ID: <170577.c1112307369@nixpkgs.nixlore.dev>
In-Reply-To: <170577@nixpkgs.nixlore.dev>
References: <170577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170577#issuecomment-1112307369
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in `mk-python-derivation.nix` the `src` there would point to a new derivation in case `separateBuild == true;` and `format == pyproject`. We could also allow `setuptools` for it but we should be migrating to pyproject. Tricky part is filtering the parameters to be passed on.

Non-wheel builds are rare so I think it's best to keep them in the same derivation and indeed use wheels as artifacts to pass on.
