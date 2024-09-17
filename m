From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: deprecate format and default to pyproject
Date: Tue, 17 Sep 2024 13:39:23 +0000
Message-ID: <253154.c2355841444@nixpkgs.nixlore.dev>
In-Reply-To: <253154@nixpkgs.nixlore.dev>
References: <253154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253154#issuecomment-2355841444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am trying to package some python libs right now, so what is now the consensus?

``pyproject = true;``

> since there are plenty of other formats out there worth supporting (egg, wheel, swig, skbuild, etc.)

I disagree. Supporting every format is just a maintenance burden especially if there is no real world usecase for it. Close to every package can use pyproject = true and the 2% other packages can use format other.

Also egg is very old, deprecated  and replaced by wheel.
wheel is mostly used for binaries but we try to package from source builds. Any package that uses wheel for source code should be switched to the sdist or better directly downloaded from source.
IIRC swig has not so great cross support and all in tree usages I could spot on the fast where embedded in some other build system. It is probably not worth it to add it at that point.
