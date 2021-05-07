From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive: 2020 -> 2021
Date: Fri, 07 May 2021 20:05:42 +0000
Message-ID: <121535.c834741501@nixpkgs.nixlore.dev>
In-Reply-To: <121535@nixpkgs.nixlore.dev>
References: <121535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121535#issuecomment-834741501
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl @leotaku `core-big` doesn't seem to build on Hydra https://hydra.nixos.org/build/142527628/nixlog/2

My guess is a parallel build problem, `cd ./../../libs/pplib && make  rebuild` doesn't happen soon enough, so the symlink to `utilsha.h` is not in place by the time Hydra tries to build luatex. Or something like that.

Edit: Indeed, it fails on my computer after setting `enableParallelBuilding = false`. So maybe `core-big` should run `make rebuild` before building.
