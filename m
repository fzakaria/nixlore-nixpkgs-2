From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: lib{gmp,mpc,mpfr,isl}-stage3: isPower64 -> no -fstack-protector
Date: Sun, 17 Jul 2022 19:31:56 +0000
Message-ID: <181802.c1186594328@nixpkgs.nixlore.dev>
In-Reply-To: <181802@nixpkgs.nixlore.dev>
References: <181802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181802#issuecomment-1186594328
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm looking at the `nix-store --query --graph $(nix-instantiate -A stdenv --arg localSystem '{ config = "powerpc64le-linux"; }')` output correctly. `mpfr/mpc` gets rebuild in `stage3` by `stage3-stdenv`. `stage3-stdenv` uses `stage2`'s `glibc` (built), `stage1`'s `binutils` (built) and `bootstra-tools`' `gcc` (not yet built).

I think it means `bootstrap-tools`'s `gcc` needs a fix. Do you know how it was built? Cross-compiled or built natively?
