From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Sun, 31 Oct 2021 04:24:26 +0000
Message-ID: <143060.c955634377@nixpkgs.nixlore.dev>
In-Reply-To: <143060@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#issuecomment-955634377
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `extra-sandbox-path` cannot contain the path to the executable itself, otherwise there will be some [interesting conflicts](https://github.com/NixOS/nixpkgs/files/7448077/nix-sandbox-conflict.log) when you try to build nix.conf.

To reproduce:

- Activate emulatedSystems using [the previous commit](https://github.com/NixOS/nixpkgs/commit/724d53ca3ff6b2089ec9841bde6c906eeb8a7a0a)
- After activation, run `nix-build --check $(nix-store -qd /etc/nix/nix.conf)` on the same machine
