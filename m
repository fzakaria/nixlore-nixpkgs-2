From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 12 does not start
Date: Wed, 21 Oct 2020 00:33:52 +0000
Message-ID: <100861.c713218287@nixpkgs.nixlore.dev>
In-Reply-To: <100861@nixpkgs.nixlore.dev>
References: <100861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100861#issuecomment-713218287
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay.

I just tried the installation from the master branch, and it was different from your case:

```
$ cat $(readlink -f $(which mathematica))
#! /nix/store/k8p54jg8ipvnfz435mayf5bnqhw4qqap-bash-4.4-p23/bin/bash -e
export USE_WOLFRAM_LD_LIBRARY_PATH='1'
exec -a "$0" "/nix/store/cgplcwr4vk3icyhq7h2hn5n2ry5qwrv6-mathematica-12.1.1/bin/.mathematica-wrapped"  "$@"
```

There was another issue that `opencv2` was marked as broken on master, so I created another patch.
