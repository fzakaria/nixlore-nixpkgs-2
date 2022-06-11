From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Sat, 11 Jun 2022 00:53:47 +0000
Message-ID: <176661.c1152821011@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1152821011
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running `nix store gc`, and trying to rebuild `stdenv`, I get an error.

```
$ nix build --rebuild .#stdenv --option substituters ''
error: derivation '/nix/store/f6d7lwrknzcwbsjds36sgfl6cqpp82qy-bootstrap-stage0-clang-wrapper-11.1.0.drv' requires non-existent output 'out' from input derivation '/nix/store/ns4bvhwbwjjwizgvm4h0yf5gz2p7x7mf-bash-5.1-p16.drv'
```

Running this on master, I also get a (different) error.

```
$ nix build --rebuild github:NixOS/nixpkgs#stdenv --option substituters ''
error: derivation '/nix/store/4xfgcw1ajb12hjgvqa2rxz2m88w6ab6x-clang-11-12-LLVMgold-path.patch.drv' requires non-existent output 'lib' from input derivation '/nix/store/rd66ahrsdnghs9yjibscm7rrxlw09afq-llvm-11.1.0.drv'
```
