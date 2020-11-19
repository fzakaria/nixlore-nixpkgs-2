From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph build broken in unstable
Date: Thu, 19 Nov 2020 18:24:18 +0000
Message-ID: <104047.c730554820@nixpkgs.nixlore.dev>
In-Reply-To: <104047@nixpkgs.nixlore.dev>
References: <104047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104047#issuecomment-730554820
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bisect appears to indicate [61a04f7](https://github.com/NixOS/nixpkgs/commit/61a04f735af6a3cdbbb6d2d234fd2dfea934fd18) as the cause, probably revealing some bad packaging issues in our tree. Specifically it's reproducible with the expression:
> 
> ```
> > nix-build -E 'with import ./. { config = {}; overlays = []; }; python3.withPackages (ps: with ps; [ jaraco_functools jaraco_collections])'
> this derivation will be built:
>   /nix/store/7s07p89snm3r9y9ryiwj2x3vqhjyjwcd-python3-3.8.6-env.drv
> building '/nix/store/7s07p89snm3r9y9ryiwj2x3vqhjyjwcd-python3-3.8.6-env.drv'...
> collision between `/nix/store/vpgacm1mhm9dwmdl9ixbcmhfj6g7dmgi-python3.8-jaraco.collections-3.0.0/lib/python3.8/site-packages/jaraco/__pycache__/__init__.cpython-38.pyc' and `/nix/store/s2hbnqf6ha2ynpkjxhp26m0ds3bimf06-python3.8-jaraco.functools-3.0.1/lib/python3.8/site-packages/jaraco/__pycache__/__init__.cpython-38.pyc'
> ```
> 
> I feel like that `__pycache__` shouldn't even exist, and that the change in [61a04f7](https://github.com/NixOS/nixpkgs/commit/61a04f735af6a3cdbbb6d2d234fd2dfea934fd18) has just highlighted that issue.

@jonringer shouldn't the `pythonNamespacesHook` resolve this issue? I suppose we should then set 
```
pythonNamespaces = [ "jaraco" ]
```
in the jaraco packages.
