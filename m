From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: bootstrap riscv64-linux (Step 1)
Date: Sat, 23 Oct 2021 13:30:59 +0000
Message-ID: <115406.c950153229@nixpkgs.nixlore.dev>
In-Reply-To: <115406@nixpkgs.nixlore.dev>
References: <115406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115406#issuecomment-950153229
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns
> I think non-reproducible bootstrap tools might be a no-go

I don't state that bootstrap tools are non-reproducible. They should, since the gcc issue is already resolved.  I give the steps and final hash mainly for others to reproduce the same result. 

> Build exotic platforms' native bootstrap tools on hydra using an emulator

I assume you mean binfmt + qemu user-mode. I tried it and it works for all packages except some `coreutils` tests. If possible, we could disable these tests, especially, the tests running programs in non-existing CWD and expecting a specific error message, and then everything would work. I'm not sure this is a good way since we need to a workaround for an emulator rather than a platform, which is quite strange. But yeah there are already [tons of workarounds of `coreutils` tests](https://github.com/NixOS/nixpkgs/blob/4a2cb3738db4c00e2fbbd0eee316952b1f210ece/pkgs/tools/misc/coreutils/default.nix).

> Fix or work around "Cross bootstrap tools have broken stackprotector support #113977" so we can use the existing cross-compiled bootstrap tools

Do you mean to just use cross-compiled bootstrap tools without another bootstrapping? This means I just need to revert the last commit here. It absolutely works. I doesn't run into the issue you mentioned, since I use the cross-compiled bootstrap tools (stage0) to get native bootstrap tools (stage1). And stage1 is still able to build stage2 bootstrap tools. Thus I built `gcc` four times in the chain without any issue.


If we need hydra to perform the build, what should I do here?
