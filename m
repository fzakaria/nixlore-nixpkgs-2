From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasmtime: 0.21.0 -> 0.35.2
Date: Sun, 03 Apr 2022 20:18:56 +0000
Message-ID: <166965.c1086941505@nixpkgs.nixlore.dev>
In-Reply-To: <166965@nixpkgs.nixlore.dev>
References: <166965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166965#issuecomment-1086941505
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nomeata I will keep looking into it. `v8` was being problematic so the first approach I wanted was to disable checks only on darwin. Now, I'm getting a linker error. I will open a PR when I have something that works :)

WIP: https://github.com/NixOS/nixpkgs/compare/master...ereslibre:wasmtime-build-darwin

The error, in case is meaningful:

```
error: could not compile `wasmtime-cli` due to previous error
error: builder for '/nix/store/rjx90jsczzn5v4y74qd79v4yivgl8255-wasmtime-0.35.2.drv' failed with exit code 101;
       last 10 log lines:
       >   = note: Undefined symbols for architecture x86_64:
       >             "_futimens", referenced from:
       >                 rustix::imp::fs::syscalls::futimens::h8cff26252e668e9b in librustix-960c26ac3e1fab35.rlib(rustix-960c26ac3e1fab35.rustix.00f71eac-cgu.4.rcgu.o)
       >             "_utimensat", referenced from:
       >                 rustix::imp::fs::syscalls::utimensat::h92f324ed16adf14b in librustix-960c26ac3e1fab35.rlib(rustix-960c26ac3e1fab35.rustix.00f71eac-cgu.4.rcgu.o)
       >           ld: symbol(s) not found for architecture x86_64
       >           clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
       >
       >
       > error: could not compile `wasmtime-cli` due to previous error
       For full logs, run 'nix log /nix/store/rjx90jsczzn5v4y74qd79v4yivgl8255-wasmtime-0.35.2.drv'.
```
