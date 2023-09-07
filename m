From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] waf: fix cross-compilation
Date: Thu, 07 Sep 2023 20:45:42 +0000
Message-ID: <252874.c1710750042@nixpkgs.nixlore.dev>
In-Reply-To: <252874@nixpkgs.nixlore.dev>
References: <252874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252874#issuecomment-1710750042
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I'm trying this locally but still seeing infinite recursion issues.

nix build .#pkgsCross.aarch64-multiplatform.ffmpeg -L
```
~/nixpkgs$ nix build .#pkgsCross.aarch64-multiplatform.ffmpeg -L; echo $?
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'ffmpeg-aarch64-unknown-linux-gnu-5.1.3'
         whose name attribute is located at /nix/store/irskqk7rkl275n7v9ga3278qrlxafsk2-source/pkgs/stdenv/generic/make-derivation.nix:300:7

       … while evaluating attribute 'buildInputs' of derivation 'ffmpeg-aarch64-unknown-linux-gnu-5.1.3'

         at /nix/store/irskqk7rkl275n7v9ga3278qrlxafsk2-source/pkgs/stdenv/generic/make-derivation.nix:347:7:

          346|       depsHostHost                = lib.elemAt (lib.elemAt dependencies 1) 0;
          347|       buildInputs                 = lib.elemAt (lib.elemAt dependencies 1) 1;
             |       ^
          348|       depsTargetTarget            = lib.elemAt (lib.elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: infinite recursion encountered

       at «none»:0: (source not available)

```
