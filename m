From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python application spends 5s on importing modules: it doesn't attempt to load pyc files
Date: Fri, 30 Jul 2021 07:04:38 +0000
Message-ID: <132023.c889678165@nixpkgs.nixlore.dev>
In-Reply-To: <132023@nixpkgs.nixlore.dev>
References: <132023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132023#issuecomment-889678165
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have applied https://github.com/NixOS/nixpkgs/pull/120858 locally and observe loading python/datetime is 4x faster:

```
$ time python -m datetime

real	0m1.355s
user	0m1.218s
sys	0m0.072s

$ time python -m datetime

real	0m1.360s
user	0m1.256s
sys	0m0.064s

$ time /nix/store/fh9ryynx60szqb5ws8rl2hsq6q040i53-python3-3.9.5/bin/python3.9 -m datetime

real	0m0.352s
user	0m0.299s
sys	0m0.036s

$ time /nix/store/fh9ryynx60szqb5ws8rl2hsq6q040i53-python3-3.9.5/bin/python3.9 -m datetime

real	0m0.356s
user	0m0.287s
sys	0m0.053s
```

The absolute path python is the one that uses optimisations.
