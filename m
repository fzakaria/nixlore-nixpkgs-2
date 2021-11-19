From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Fri, 19 Nov 2021 14:22:51 +0000
Message-ID: <146583.c974114797@nixpkgs.nixlore.dev>
In-Reply-To: <146583@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#issuecomment-974114797
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so does this also mean that these llvm packages should be in mesa's depsHostHost rather than its buildInputs?

I think so. But it causes evaluation error when building `pkgsCross.aarch64-multiplatform.buildPackages.mesa`, even though I manually specify the package like `depsHostHost = [ pkgsHostHost.* ]`.
```
error: `valueHostHost` unimplemented: pass manually rather than relying on splice.
```
The error is from
https://github.com/NixOS/nixpkgs/blob/e8659f7bf6b850e00c23d88901a028d0b482c263/pkgs/top-level/splice.nix#L45

It seems that `depsHostHost` is not well implemented but I'm not sure why. The ancient code was introduced in 2017. :thinking:
