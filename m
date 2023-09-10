From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howdy: init at 2.6.1
Date: Sun, 10 Sep 2023 11:46:42 +0000
Message-ID: <254359.c1712792213@nixpkgs.nixlore.dev>
In-Reply-To: <254359@nixpkgs.nixlore.dev>
References: <254359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254359#issuecomment-1712792213
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you actually tested running Howdy? The following command doesn't really work for me:
```
$ sudo result/bin/howdy add
Traceback (most recent call last):
  File "<...>/nixpkgs/result/bin/howdy", line 95, in <module>
    import cli.add
  File "/nix/store/mkb8yd779068cgx5bqjr0jv84h05rq9k-howdy-2.6.1/lib/security/howdy/cli/add.py", line 10, in <module>
    import numpy as np
ModuleNotFoundError: No module named 'numpy'
```
Looks like additional Python packages are required. This can be done using `python3.withPackages (ps: with ps; [ (you-tell-me) ])`.
