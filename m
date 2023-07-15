From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: init at 4.3.0.post1
Date: Sat, 15 Jul 2023 01:13:02 +0000
Message-ID: <243459.c1636606409@nixpkgs.nixlore.dev>
In-Reply-To: <243459@nixpkgs.nixlore.dev>
References: <243459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243459#issuecomment-1636606409
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't work for me:
```
ERROR: Could not find a version that satisfies the requirement py-radix-sr (from irrd) (from versions: none)
ERROR: No matching distribution found for py-radix-sr
```
Seems like using `fetchFromGitHub` makes it such that the package is called `py-radix` instead. Adding
```
postPatch = ''
  substituteInPlace setup.py \
    --replace "name='py-radix'" "name='py-radix-sr'"
'';
```
should fix it. I suggest opening an upstream issue about the mismatch between GitHub and the sdist (also the missing version on PyPI).
