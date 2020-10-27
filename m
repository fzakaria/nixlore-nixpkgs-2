From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Post 20.09 cleanup
Date: Tue, 27 Oct 2020 19:49:15 +0000
Message-ID: <101863.c717494500@nixpkgs.nixlore.dev>
In-Reply-To: <101863@nixpkgs.nixlore.dev>
References: <101863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101863#issuecomment-717494500
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was more taking inspiration from pythonPackages. Where you ask `python3Packages.isPyPy` or something like that. In the case of kernels, it would be `linuxPackages.isZen` or `linuxPackages.kernel.isZen`. And so this way on kernel modules, I could something like:
```
  meta.broken = with kernel; isHardened || isZen || isXen;
```
