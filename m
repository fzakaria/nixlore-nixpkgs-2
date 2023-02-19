From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: fix building foreign toolchain on aarch64-darwin
Date: Sun, 19 Feb 2023 12:27:02 +0000
Message-ID: <217058.c1435975607@nixpkgs.nixlore.dev>
In-Reply-To: <217058@nixpkgs.nixlore.dev>
References: <217058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217058#issuecomment-1435975607
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like simavr works around that problem by using [a custom setup hook that strips a few unsupported flags](https://github.com/NixOS/nixpkgs/blob/4c7a1272a28217ed59c0ea31049e580c82b28582/pkgs/development/tools/simavr/setup-hook-darwin.sh#L2) - this works for simavr, but still leaves avr-gcc non-functional per se (e.g. when one does `nix shell nixpkgs#pkgsCross.avr.buildPackages.gcc11`).
