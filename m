From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add/fix darwin support for various virt-manager dependencies
Date: Tue, 11 Jan 2022 23:14:22 +0000
Message-ID: <152348.c1010451296@nixpkgs.nixlore.dev>
In-Reply-To: <152348@nixpkgs.nixlore.dev>
References: <152348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152348#issuecomment-1010451296
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, nixpkgs-review failed for me:

```
building '/nix/store/53jl7cn13wk51b42wxbgyqkm8v6m620s-bootstrap-stage2-stdenv-darwin.drv'...
building '/nix/store/x3pmi0qp8bbj07ynpr125h0cvfysvnsg-bootstrap-stage2-stdenv-darwin.drv'...
error: output '/nix/store/kknyif7z0py8h6gybp47fdzp5dgib90h-bootstrap-stage2-stdenv-darwin' is not allowed to refer to the following paths:
         /nix/store/5p5pncjap0kax6jzsh5jxq2nz5h75b7y-zstd-1.5.1
         /nix/store/m4vzwxx1qvvbpslisljzz35xx0n5ay3w-libunistring-0.9.10
         /nix/store/x7x5s166m6dn6vanr0zcwm9pkrprvsbg-libidn2-2.3.2
error: output '/nix/store/ynngj9vlnl6q5bd5v63yrhpvx4vwq48n-bootstrap-stage2-stdenv-darwin' is not allowed to refer to the following paths:
         /nix/store/5p5pncjap0kax6jzsh5jxq2nz5h75b7y-zstd-1.5.1
         /nix/store/m4vzwxx1qvvbpslisljzz35xx0n5ay3w-libunistring-0.9.10
         /nix/store/x7x5s166m6dn6vanr0zcwm9pkrprvsbg-libidn2-2.3.2
error: 1 dependencies of derivation '/nix/store/q7ypyd32hdss0637v51vb4dp3l1mbm81-adv_cmds-119.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sf98rj1zplhwghc7a370xhdgq8f9pxbg-bash-5.1-p12.drv' failed to build
error: build of '/nix/store/48frjw3q6fdpf4wfzi1d944ypxa8whx9-stdenv-darwin.drv', '/nix/store/i21njz3vb4ljfh84mj26a4giidawhg75-bash-interactive-5.1-p12.drv', '/nix/store/sf98rj1zplhwghc7a370xhdgq8f9pxbg-bash-5.1-p12.drv' failed
$ git worktree prune
```

However, @alyssais mentioned in the Darwin room that Darwin stdenv is broken on staging so this may (I suspect it is) just be a consequence of that.
