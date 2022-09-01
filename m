From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: Add cuda option
Date: Thu, 01 Sep 2022 20:22:15 +0000
Message-ID: <189321.c1234741287@nixpkgs.nixlore.dev>
In-Reply-To: <189321@nixpkgs.nixlore.dev>
References: <189321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189321#issuecomment-1234741287
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yea, if the package needs cuda at build time, I don't think there's anyway around this. Although I'm curious how the interaction between different cudatoolkits willhave.

Indeed, CUDA versions can be quite finnicky and they do not shy away from making breaking changes. This makes the maintenance of a global CUDA version highly challenging, eg. "I need to run CUDA-optional packages X and Y, but they do not support any CUDA versions in common".

We've encountered this quite a bit already with different ML frameworks having differing CUDA requirements. Since we rely on using `cudaPackages` as buildInputs there are no conflicts, however.
