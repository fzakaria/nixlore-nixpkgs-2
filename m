From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certain nginx modules fail to build
Date: Tue, 26 Jul 2022 12:41:12 +0000
Message-ID: <182935.c1195431001@nixpkgs.nixlore.dev>
In-Reply-To: <182935@nixpkgs.nixlore.dev>
References: <182935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182935#issuecomment-1195431001
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fail to understand why this happens. As I understand it, `remove-references-to` should do the right thing. For the `ipscrub` case, it gets called with ` /nix/store/iac2im07w0ajxwmk2nc1863pcp96ghsq-ipscrub/ipscrub` as the store path to remove. I thought that the final `/ipscrub` might throw it off:

> https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/remove-references-to/remove-references-to.sh

The first `seq` correctly extracts the hash from the command line argument, trying on the console

```
$ echo "/nix/store/iac2im07w0ajxwmk2nc1863pcp96ghsq-ipscrub/ipscrub" | sed -n "s|^/nix/store/\\([a-z0-9]\{32\}\\)-.*|\1|p"
iac2im07w0ajxwmk2nc1863pcp96ghsq
```

So the second `sed` invocation should replace it with a bunch of `e` and then `disallowedReferences` would have nothing to complain about and everything would work out. Evidently, it's not that simple.

Of course it would be easy to just drop the `disallowedReferences` and have the benefit of dropping some useless dependencies where it's effective while not hurting others, but I'd really like to understand what's going wrong here.
