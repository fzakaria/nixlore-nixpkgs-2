From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrong MacOS sdk version is detect
Date: Tue, 27 Jul 2021 18:59:24 +0000
Message-ID: <131723.c887757493@nixpkgs.nixlore.dev>
In-Reply-To: <131723@nixpkgs.nixlore.dev>
References: <131723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131723#issuecomment-887757493
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another miner issue but also related to version detection.
Output directory contains another sdk version not equal to 10.12 nor 10.13 but 10.6!:
```
clang -Wno-unused-argument -I/nix/store/096xl1vmxg7hn19pj8s624rpc7h4gdyp-python3-3.9.4/include/python3.9\
 -c Modules/_Foundation_inlines.m -o build/temp.macosx-10.6-x86_64-3.9/Modules/_Foundation_inlines.o
```
It doesn't break anything but looks weird. It must be in sync with version used for building. I was not able to grep location where `-o <path>` is generate to trace further.

When I run `python3 setup.py build` without nix I get a correct version of sdk there.
So this is unlikely a pyobjc bug.
