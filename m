From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.libhwy: fix build
Date: Mon, 08 May 2023 20:22:58 +0000
Message-ID: <230761.r1417460532@nixpkgs.nixlore.dev>
In-Reply-To: <230761@nixpkgs.nixlore.dev>
References: <230761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230761#pullrequestreview-1417460532
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think the issue was that `.library` does not exist in some circumstances:

```
nix-repl> pkgsCross.aarch64-multiplatform.stdenv.hostPlatform.extensions.library
error: attribute 'library' missing

       at «string»:1:1:

            1| pkgsCross.aarch64-multiplatform-musl.stdenv.hostPlatform.extensions.library
             | ^

nix-repl> pkgsCross.aarch64-multiplatform.stdenv.hostPlatform.extensions.sharedLibrary
".so"

nix-repl> 
```

But pkgsCross.aarch64-multiplatform.libhwy works fine so idk

Reviewed-by: yu-re-ka <yu-re-ka@users.noreply.github.com>
