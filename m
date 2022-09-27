From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.3.20 -> 0.3.21
Date: Tue, 27 Sep 2022 11:58:58 +0000
Message-ID: <185997.c1259400643@nixpkgs.nixlore.dev>
In-Reply-To: <185997@nixpkgs.nixlore.dev>
References: <185997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185997#issuecomment-1259400643
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It now won't build on aarch64-linux: https://hydra.nixos.org/build/192404851
```
cc1: error: invalid feature modifier 'sve2' in '-march=armv8.5-a+sve+sve2+bf16'
```

I suspect that's because we still default to gcc 9 on that platform.
