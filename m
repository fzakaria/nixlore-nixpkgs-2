From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Fri, 20 Dec 2024 00:55:45 +0000
Message-ID: <197885.c2556039620@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2556039620
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may now be infeasible for hydra to build some critical rocm packages on its current runners in a 10 hour time limit.
Some packages take hundreds of GB of RAM or hundreds of GB of /build even with a restricted target set.
composable_kernel for 6.3.0 being built for just two gfx targets with a current gen 128c build server takes ~3 hours and peaks over 200GB of RAM. Increasing this to the full target list + running on a less powerful builder will not complete within the limit.
