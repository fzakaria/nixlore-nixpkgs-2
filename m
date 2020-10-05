From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvm{8,11}-ce: init at 20.2.0
Date: Mon, 05 Oct 2020 18:57:13 +0000
Message-ID: <99631.c703824918@nixpkgs.nixlore.dev>
In-Reply-To: <99631@nixpkgs.nixlore.dev>
References: <99631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99631#issuecomment-703824918
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm relieved that this works. The top-level binaries work at first glance and seem to runs just fine from what I've tested. I don't know how the 3rd party plugin development story is with this. But knowing that we should be able the override the truffle paths.

I wonder how we should handle the llvm toolchain as is documented here https://www.graalvm.org/reference-manual/llvm/Compiling/

```
[nix-shell:~/.cache/nixpkgs-review/pr-99631]$ results/graalvm11-ce/bin/lli --print-toolchain-path
/nix/store/5qgfk0bp9byfs80vkhqsqbpfarng6cpf-graalvm11-ce-20.2.0/languages/llvm/native/bin
```

with the printed toolchain path I try to compile the hello.c

```
/nix/store/5qgfk0bp9byfs80vkhqsqbpfarng6cpf-graalvm11-ce-20.2.0/languages/llvm/native/bin/clang hello.c -o hello
Tool execution failed. Are you sure the toolchain is available at /nix/store/5qgfk0bp9byfs80vkhqsqbpfarng6cpf-graalvm11-ce-20.2.0/lib/llvm
You can install it via GraalVM updater: `gu install llvm-toolchain`

More infos: https://www.graalvm.org/docs/reference-manual/languages/llvm/
```

I doubt we are able to use the graal updater with nixos.

Could you have a look if you are able to compile to llvm bytecode with the bundled llvm toolchain?

Getting this to work would be the easiest solution by far. And since it's broken on hydra atm, just merge it for now until we have better, or we can improve this and forget about compiling graalvm from sources.
