From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos tests atop: don't allow unfree packages
Date: Tue, 05 Apr 2022 20:49:37 +0000
Message-ID: <167163.c1089329761@nixpkgs.nixlore.dev>
In-Reply-To: <167163@nixpkgs.nixlore.dev>
References: <167163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167163#issuecomment-1089329761
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I just re-read the PR and saw that you didn't disable the atopgpu-specific tests.
These pull in [pynvml](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/atop/default.nix#L24) which depends on cudatoolkit.
I'd just remove the [test helper](ttps://github.com/FRidh/nixpkgs/blob/9879ee9c88000a2a3de34c512b0f0ed85a51f997/nixos/tests/atop.nix#L98) altogether and remove [the atopgpu specific test](https://github.com/FRidh/nixpkgs/blob/9879ee9c88000a2a3de34c512b0f0ed85a51f997/nixos/tests/atop.nix#L182).

Alternatively, the test could stay in-tree but shouldn't run by default.
