From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Fri, 29 Apr 2022 23:53:28 +0000
Message-ID: <168826.c1113866154@nixpkgs.nixlore.dev>
In-Reply-To: <168826@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#issuecomment-1113866154
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> u-boot and opensbi is broken by binutils 2.38, you can find the additional patches requires at https://github.com/NickCao/nixos-riscv. Additionally, there is prebuilt binary at https://hydra.nichi.co/build/1321930 that can be directly flashed.

Oh so it was binutils after all. There's a temporary workaround using ``NIX_CFLAGS_COMPILE = "-march=rv64gc_zicsr_zifencei";`` in u-boot's default.nix in the meantime.
