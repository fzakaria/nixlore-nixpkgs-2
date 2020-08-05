From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ledger 3.2.1 fails to build on Darwin
Date: Wed, 05 Aug 2020 23:36:17 +0000
Message-ID: <94755.c669598804@nixpkgs.nixlore.dev>
In-Reply-To: <94755@nixpkgs.nixlore.dev>
References: <94755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94755#issuecomment-669598804
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the error you're seeing is that a header `pyconfig.h` from `python` package isn't able to be found.
```
[16:33:34] jon@jon-desktop /home/jon/projects/nixpkgs (fix-smartd-docbook)
$ nix-build -A python
/nix/store/hngp562dxvyj3pfvph1nyqnr03sswxy5-python-2.7.18
[16:33:59] jon@jon-desktop /home/jon/projects/nixpkgs (fix-smartd-docbook)
$ ls  ./result/include/python2.7/pyconfig.h
./result/include/python2.7/pyconfig.h
```

I don't have a darwin machine to see why these two are different
