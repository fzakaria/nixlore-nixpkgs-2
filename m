From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] firefox: use rustc.llvmPackages.stdenv with LLVM bintools, fix deadlock
Date: Sat, 13 Nov 2021 00:12:37 +0000
Message-ID: <145459.c967738973@nixpkgs.nixlore.dev>
In-Reply-To: <145459@nixpkgs.nixlore.dev>
References: <145459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145459#issuecomment-967738973
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann
> I think in this case I'd just suggest to use a different name for the thing at hand. `useLLVM` is already vague enough in its current form and here it is just supposed to do a single specific thing: How about `allowGccLibs` or `addGccToolchain` or something along those lines? It's a bit tricky because other factors play a role.

I'd prefer `useGccLibs` and `useGccToolchain`.

Also worth mentioning that the original issue is only about `--gcc-toolchain`, not about `useGccForLibs` (`-L`, `-B` and etc). It's just my change on `useLLVM` that turns off both of them. Because I personally think in pure LLVM toolchain, there should be no `gcc`-related things at all in stdenv, and if pkgs requires both gcc and LLVM, they should explicit introduce the other one. That actually happens since some rust crates in `firefox` explicitly emit `-lgcc` and/or `-lstdc++`, so I need to [add them back in `nativeBuildInputs`](https://github.com/NixOS/nixpkgs/pull/145459/files#diff-e3657e151bc76a990d176c9eb753b319e2e39ca4bf1732a5c705ed060ea3a6b0R199).

What's you opinion on this? Should we keep `gccLibs` for `clangUseLLVM`, or drop it and let packages themselves to introduce if needed (like what I did currently)?
