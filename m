From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtpms: 0.9.3 -> 0.9.4
Date: Tue, 26 Apr 2022 17:32:36 +0000
Message-ID: <170451.c1110068140@nixpkgs.nixlore.dev>
In-Reply-To: <170451@nixpkgs.nixlore.dev>
References: <170451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170451#issuecomment-1110068140
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review on darwin currently failing on unrelated dependencies:

```
$ nix-env --option system x86_64-darwin -f /Users/wcohen/.cache/nixpkgs-review/pr-170451/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages updated:
libtpms (0.9.3 → 0.9.4) swtpm

$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/wcohen/.cache/nixpkgs-review/pr-170451/build.nix
error: builder for '/nix/store/np9pjkbs6rdmdyp4flwd5kq546i7m60i-network_cmds-481.20.1.drv' failed with exit code 1;
       last 10 log lines:
       > /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/unbound/validator/val_secalgo.c:532:5: warning: implicit declaration of function 'EVP_MD_CTX_cleanup' is invalid in C99 [-Wimplicit-function-declaration]
       >         if(EVP_MD_CTX_cleanup(&ctx) == 0) {
       >            ^
       > 2 warnings and 3 errors generated.
       >
       > ** BUILD FAILED **
       >
       > The following build commands failed:
       >     CompileC /private/tmp/nix-build-network_cmds-481.20.1.drv-0/network_cmds-481.20.1/Intermediates/network_cmds.build/Release/unbound.build/Objects-normal/x86_64/val_secalgo.o unbound/validator/val_secalgo.c normal x86_64 c com.apple.compilers.llvm.clang.1_0.compiler
       > (1 failure)
       For full logs, run 'nix log /nix/store/np9pjkbs6rdmdyp4flwd5kq546i7m60i-network_cmds-481.20.1.drv'.
error: 1 dependencies of derivation '/nix/store/4dhl13rnic7flq5bx0ymy3ksqv5wabwr-netstat-network_cmds-481.20.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fyn7j1y9fq32r2558gqw0nw6g133b4pq-swtpm-0.7.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fq2c6wivf23i4kx8kl1p7rrphcxd376a-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/170451

1 package failed to build:
swtpm

1 package built:
libtpms
```
