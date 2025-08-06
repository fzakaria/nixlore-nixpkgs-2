From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2_pvgrub_image: fix evaluation on armv7l-linux and riscv{32,64}-linux
Date: Wed, 06 Aug 2025 03:35:41 +0000
Message-ID: <213612.c3157291316@nixpkgs.nixlore.dev>
In-Reply-To: <213612@nixpkgs.nixlore.dev>
References: <213612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213612#issuecomment-3157291316
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not because of a lack of supported platforms declaration, it's because `meta.platforms` was declared incorrectly in the first place. While this fixed the evaluation error on ARM and RISC-V, we should make it clear that only two x86 platforms are supported in PvGrub, and simply adding unsupported platforms to fix evaluation errors is misleading.

See #374753, and my [comment](https://github.com/NixOS/nixpkgs/pull/374753#issuecomment-3157282211) underneath.
