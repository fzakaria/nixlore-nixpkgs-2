From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Wed, 01 Mar 2023 03:08:04 +0000
Message-ID: <218265.c1449265826@nixpkgs.nixlore.dev>
In-Reply-To: <218265@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#issuecomment-1449265826
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm desperate. Tensorflow doesn't build with overridden `stdenv` either. Wonder the error actually comes from some `libpython` and if we should be doing the opposite: building against gcc12 (this'll only work with cuda12, I think; cuda11+gcc12+allow-unsuported-compiler give me some random "missing a declaration")...

1. Running an overriden-stdenv build with `doCheck = false` so I can inspect runpaths interactively
2. Running a build against `cudaPackages_12`

EDIT: cuda12 build failed at `cudaPackages_12.nccl`; I think nvidia's redist package has broken symlinks, but I didn't investigate
