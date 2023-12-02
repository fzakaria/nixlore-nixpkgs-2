From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python dependencies are no longer checked
Date: Sat, 02 Dec 2023 21:48:41 +0000
Message-ID: <253131.c1837261826@nixpkgs.nixlore.dev>
In-Reply-To: <253131@nixpkgs.nixlore.dev>
References: <253131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253131#issuecomment-1837261826
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With my [poc (same as OP but updated)](https://github.com/lourkeur/nixpkgs-python-dependency-bypass) it's different:
```
doCheck | setuptools | pyproject
false        | bad           | bad
true         | good         | bad

bad: no dependency check, successful build
good: dependency check and error
```

I can also show that in the `pyproject` case, if I add `pythonImportsCheckHook`, it fixes it. It's usually a good idea to add it anyways but I discovered that randomly earlier today.
