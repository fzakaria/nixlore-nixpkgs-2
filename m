From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.debugpy
Date: Thu, 16 Mar 2023 03:24:46 +0000
Message-ID: <221359.c1471234201@nixpkgs.nixlore.dev>
In-Reply-To: <221359@nixpkgs.nixlore.dev>
References: <221359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221359#issuecomment-1471234201
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I just ran it again and it just looks like there was just an unrelated error in one of the commits it sampled before:

```
Bisect Log (12)
git bisect start 'a86610144f60e8a54f12a75f2ca0ad62e2a5b7fa' 'c34e72182fa2a19a471014b849430b84fdedfb3d'
a86610144f60 bad Merge #219444: staging-next 2023-03-04
c34e72182fa2 good Merge pull request #221295 from fabaff/sqlfluff-bump

git bisect bad e31511712473af7374b9c09609f4b1d7e2980a4b
e31511712473 bad python3Packages.pyglet: 2.0.2.1 -> 2.0.4

git bisect good 87bfed87336d693fcf2de10c9a1861ea4d6ca6ae
87bfed87336d good Merge pull request #218582 from trofi/gnumake-update

git bisect bad 75dcf915a22b01b026fae9a2fb3ed2fd7de2d96e
75dcf915a22b bad python3Packages.enaml: 0.15.2 -> 0.16.0

git bisect bad 06d6e8a0ffdeaba1c4614f7407661dc8ec678776
06d6e8a0ffde bad python3Packages.argh: 0.27.2 -> 0.28.1

git bisect bad 8b711e85571b3ccb400e07a7d807fe39f0016b4b
8b711e85571b bad python310Packages.pytest: 7.2.0 -> 7.2.1

git bisect good a74c8d03eab9dc9dd582e939769fab5fb90cd242
a74c8d03eab9 good Merge staging-next into staging

git bisect good d6d83488a774a789a902c3b4f462faa922acf106
d6d83488a774 good Merge pull request #218969 from superherointj/python311Packages.markdown2-2.4.8

git bisect bad ecc65ff29c727b712912826357f7b321cc0a42f5
ecc65ff29c72 bad python310Packages.poetry-core: 1.4.0 -> 1.5.1

git bisect bad eec8bd84c0d849d537740d7d47a9daf8a7951114
eec8bd84c0d8 bad python310Packages.pip: 22.3.1 -> 23.0.1

git bisect bad 451c63214766d3bb8d078620cff4dc74463c5bc8
451c63214766 bad python310Packages.setuptools: 65.0.3 -> 67.4.0

451c63214766d3bb8d078620cff4dc74463c5bc8 is the first bad commit
```

If this wasn't going to work I was thinking of adding failing inputDrvs as a skip condition. Didn't need to, but it'll be helpful for next time!
