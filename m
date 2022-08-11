From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup isn't patching binaries in `$sysroot/libexec`.
Date: Thu, 11 Aug 2022 06:25:14 +0000
Message-ID: <186052.c1211594652@nixpkgs.nixlore.dev>
In-Reply-To: <186052@nixpkgs.nixlore.dev>
References: <186052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186052#issuecomment-1211594652
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This workaround seems okay for now:
```sh
patchelf --set-interpreter $(patchelf --print-interpreter $(rustc --print=sysroot)/bin/rustc) \
  $(rustc --print=sysroot)/libexec/rust-analyzer-proc-macro-srv
```

However, this reminds me that because of how the `@dynamicLinker@`/`@libPath@` values get compiled into nixpkgs-provided `rustup`, and *only* passed to `patchelf` (but *not* recorded as a GC root inside the toolchain-specific dir, at all), there's fragility when doing system updates and GC-ing the old `ld-linux` being referenced etc. ([we solved this for `rust-lang/rust` bootstrapping](https://github.com/rust-lang/rust/blob/187654481fd828e495919295369d33827f10e1c4/src/bootstrap/bootstrap.py#L518-L529) but this never got communicated to the `nixpkgs` `rustup` patch maintainers etc. - let me know if I should open an issue for that)
