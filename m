From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Tue, 29 Nov 2022 19:52:12 +0000
Message-ID: <202526.c1331209005@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1331209005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a problem already demonstrated by ofborg:

```
error: a 'x86_64-linux' with features {gccarch-x86_64-v2} is required to build '/nix/store/1d3i945hp1cgiwnrb50y80ps7d69qc29-python-setup-hook.sh.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```

I am not sure how to solve this properly.

We could remove the requiredSystemFeatures from make-derivation and assume that any x86 machines supports at least x86_64-v1/2.

Or we do not set gcc.arch for now which probably only improves performance where we explicitly defined something.
