From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: prune broken symlinks in `postFixup`
Date: Wed, 22 Feb 2023 21:01:29 +0000
Message-ID: <217322.c1440791219@nixpkgs.nixlore.dev>
In-Reply-To: <217322@nixpkgs.nixlore.dev>
References: <217322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217322#issuecomment-1440791219
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe JAX does, though I remember Tensorflow failing at the very end of its very, very long build with an error about GLIBCXX. I haven't looked too much at it since it's been a constant failure across all of my PRs, but I wonder if it has something to do with compiler versions gone awry? Might need to make sure the derivation is being built `cudatoolkit.cc` and not whatever `stdenv` provides.

EDIT: the error is linked in the OP: https://gist.github.com/ConnorBaker/06ceb965a933ae0659dfce58f9a8c654#file-kv64kshayamrvh5jsfzkx9hzi2dsq81l-tensorflow-gpu-2-11-0-drv-log-L288

```python
ImportError: /nix/store/ps7an26cirhh0xy1wrlc2icvfhrd39cj-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/jlx2nfpi73sjb0f3096cly5ik8arw9k9-icu4c-72.1/lib/libicuuc.so.72)
```

EDIT2: Seems like this has been reported elsewhere https://github.com/NixOS/nixpkgs/issues/216361.
