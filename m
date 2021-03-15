From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dateparser: run tests
Date: Mon, 15 Mar 2021 16:29:01 +0000
Message-ID: <115843.c799558875@nixpkgs.nixlore.dev>
In-Reply-To: <115843@nixpkgs.nixlore.dev>
References: <115843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115843#issuecomment-799558875
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, the error boils down to
```
zoneinfo._common.ZoneInfoNotFoundError: 'No time zone found with key US/Eastern'
```
Could it be that the zoneinfo module (which was only introduced in Python 3.9) doesn't have access to time zone data in the build sandbox? I can confirm that, even in `nix-shell --pure -p python39`,
```
$ python3
Python 3.9.2 (default, Feb 19 2021, 13:34:46)
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from zoneinfo import ZoneInfo
>>> ZoneInfo(key='US/Eastern')
zoneinfo.ZoneInfo(key='US/Eastern')
```
is not a problem and that disabling the sandbox makes the tests go through fine.
cc @FRidh @jonringer
