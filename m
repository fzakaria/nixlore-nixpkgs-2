From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [20.09] Staging
Date: Wed, 10 Feb 2021 19:30:23 +0000
Message-ID: <112373.c776960207@nixpkgs.nixlore.dev>
In-Reply-To: <112373@nixpkgs.nixlore.dev>
References: <112373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112373#issuecomment-776960207
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea, but we specify a very low target
```
$ nix eval -f . openblas.makeFlags
[ "BINARY=64" "CC=cc" "CROSS=0" "DYNAMIC_ARCH=1" "FC=gfortran" "HOSTCC=cc" "INTERFACE64=1" "NO_AVX512=1" "NO_BINARY_MODE=" "NO_SHARED=0" "NO_STATIC=1" "NUM_THREADS=64" "PREFIX=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9" "TARGET=ATHLON" "USE_OPENMP=1" ]
```
if specialized isa extensions are being snuck in, then sure we can revert. I just can't review this PR then (outside of hydra eval)
