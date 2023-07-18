From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.extensions.sharedLibrary: do not `throw`
Date: Tue, 18 Jul 2023 06:40:48 +0000
Message-ID: <244118.c1639593977@nixpkgs.nixlore.dev>
In-Reply-To: <244118@nixpkgs.nixlore.dev>
References: <244118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244118#issuecomment-1639593977
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to implement [@trofi's suggestion](https://github.com/NixOS/nixpkgs/pull/244118#issuecomment-1639575805), but using `lib.optionalAttrs` instead of dynamic attributes.

No drv-hash change (or eval failure) with `NIX_VALIDATE_EVAL_NONDETERMINISM=1` for all my usual builds (mips, powerpc, aarch64, x86_64) as well as `tests.cross.sanity`.
