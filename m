From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: tighten condition for inhibit_libc=true
Date: Sat, 07 Oct 2023 09:17:41 +0000
Message-ID: <241206.c1751661417@nixpkgs.nixlore.dev>
In-Reply-To: <241206@nixpkgs.nixlore.dev>
References: <241206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241206#issuecomment-1751661417
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `pkgsMusl.nix`:

```
       error: attribute 'useLLVM' missing

       at /nix/store/m2vqij78lfy9rvrmws264jpr7q78q98w-source/pkgs/development/compilers/gcc/common/pre-configure.nix:125:45:

          124|                       targetPlatform.config == hostPlatform.config &&
          125|                       (stdenv.cc.isClang || stdenv.targetPlatform.useLLVM)) ''
             |                                             ^
          126|   export inhibit_libc=true

```

```

$ nix eval -f . pkgsMusl.pkgsStatic.stdenv.targetPlatform.useLLVM
error: attribute 'useLLVM' in selection path 'pkgsMusl.pkgsStatic.stdenv.targetPlatform.useLLVM' not found

$ 
```
