From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Wed, 16 Nov 2022 10:26:15 +0000
Message-ID: <199599.c1316759695@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1316759695
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is not just HDD space (Nix is not that good at optimising that anyway), but also dependence on network availability for rebuilds. Or should we just explicitly make entire stdenv installed by default on NixOS?

Adding data after the end of an ELF file doesn't bother the kernel or the dynamic loader (e.g. SBCL does that to append the image to the base runtime). And as long as `/proc/self/exe` is available and readable (both can be false on some properly working GNU/Linux systems, but for wrappers on NixOS we have both conditions be true), you can read from there and not from `.real`; appending `\n/nix/store/…` to a binary wrapper is no harder than writing it to a separate file. Or, indeed, make an in-place replacement safe with some trick, which might be not worth it because then the trick needs to be maintained.
