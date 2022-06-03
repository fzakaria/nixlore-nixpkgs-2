From: "matthewpi" <matthewpi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infra: init at 0.13.3
Date: Fri, 03 Jun 2022 17:20:32 +0000
Message-ID: <176009.c1146195729@nixpkgs.nixlore.dev>
In-Reply-To: <176009@nixpkgs.nixlore.dev>
References: <176009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176009#issuecomment-1146195729
X-GitHub-Login: matthewpi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 176009` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 
> ```
> error: builder for '/nix/store/b2scfblbdhqzycjy3vx6q55pgfwl49ck-infra-0.13.1.drv' failed with exit code 1;
>        last 10 log lines:
>        > github.com/infrahq/infra/internal/server
>        > github.com/infrahq/infra/internal/cmd
>        > github.com/infrahq/infra
>        > # github.com/infrahq/infra
>        > /nix/store/qlm24w1k0k5fh3x2bspc3wbzhn5dv3ns-go-1.18.2/share/go/pkg/tool/darwin_amd64/link: running clang failed: exit status 1
>        > Undefined symbols for architecture x86_64:
>        >   "_SecTrustEvaluateWithError", referenced from:
>        >       _crypto/x509/internal/macos.x509_SecTrustEvaluateWithError_trampoline.abi0 in go.o
>        > ld: symbol(s) not found for architecture x86_64
>        > clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
>        For full logs, run 'nix log /nix/store/b2scfblbdhqzycjy3vx6q55pgfwl49ck-infra-0.13.1.drv'.
> error: 1 dependencies of derivation '/nix/store/12l6cnnjq0qgixmzr3sfwamgqcqljscw-review-shell.drv' failed to build
> ```

This is caused by using go1.18 which on Nix fails to build on `x86_64-darwin` due to using an older macOS SDK (10.12).  https://github.com/NixOS/nixpkgs/issues/101229
