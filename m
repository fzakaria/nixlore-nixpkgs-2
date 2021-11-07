From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable tests
Date: Sun, 07 Nov 2021 09:37:20 +0000
Message-ID: <140317.c962571782@nixpkgs.nixlore.dev>
In-Reply-To: <140317@nixpkgs.nixlore.dev>
References: <140317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140317#issuecomment-962571782
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests don't work for me as is on `staging` branch, bisected down to this commit. Failure looks like:

```
$ nix build -f. openssh -L
...
openssh> .SKIPPED: putty interop tests not enabled
openssh> make[1]: *** [Makefile:234: t-exec-interop] Error 1
openssh> make[1]: Leaving directory '/build/openssh-8.8p1/regress'
openssh> make: *** [Makefile:721: interop-tests] Error 2
openssh> make: *** Waiting for unfinished jobs....
openssh> /build/openssh-8.8p1/regress/ssh-rsa already exists.
openssh> Overwrite (y/n)? ssh-keygen for ssh-rsa failed
openssh> failed simple connect
openssh> make[1]: *** [Makefile:219: t-exec] Error 1
openssh> make[1]: Leaving directory '/build/openssh-8.8p1/regress'
openssh> make: *** [Makefile:721: t-exec] Error 2
openssh> .... 103 tests ok
```

Not clear what is failing. Full log: [openssh-8.8p1.txt](https://github.com/NixOS/nixpkgs/files/7491961/openssh-8.8p1.txt)
