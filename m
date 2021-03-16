From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bepasty: 0.5.0 -> 1.0.0
Date: Tue, 16 Mar 2021 08:06:11 +0000
Message-ID: <116429.r612934726@nixpkgs.nixlore.dev>
In-Reply-To: <116429@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429#pullrequestreview-612934726
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Since Font Awesome is already packaged in Nixpkgs, we should make use of https://xstatic.readthedocs.io/en/latest/packaging.html#notes-for-linux-or-other-os-package-maintainers for it.

We could also add a `checkPhase` that runs a little Python script:
```py
from xstatic.main import XStatic
__import__('xstatic.pkg', fromlist=['font-awesome'])
```
