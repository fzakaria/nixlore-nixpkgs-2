From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.20.1 -> 2.21
Date: Fri, 02 Oct 2020 10:19:35 +0000
Message-ID: <98471.c702649521@nixpkgs.nixlore.dev>
In-Reply-To: <98471@nixpkgs.nixlore.dev>
References: <98471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98471#issuecomment-702649521
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sikmir could you try set in the derivation this?:
> 
> ```nix
> GETTEXT_SYSTEM = true;
> ```
> 
> I'm trying to follow [this](https://github.com/Koka/gettext-rs#manual-configuration).

The same result:
```
..
   Compiling gettext-rs v0.5.0
     Running `rustc --crate-name gettextrs /private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-newsboat-2.21.drv-0/newsboat-2.21-vendor.tar.gz/gettext-rs/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -Cembed-bitcode=no -C metadata=5a6fb6ac89878a0e -C extra-filename=-5a6fb6ac89878a0e --out-dir /private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-newsboat-2.21.drv-0/source/target/release/deps -C linker=/nix/store/sw7b2gcklaj3iy5ikv7ag163bpry3ivb-clang-wrapper-7.1.0/bin/cc -L dependency=/private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-newsboat-2.21.drv-0/source/target/release/deps --extern gettext_sys=/private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-newsboat-2.21.drv-0/source/target/release/deps/libgettext_sys-00750fbde98dd8d4.rmeta --extern locale_config=/private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-newsboat-2.21.drv-0/source/target/release/deps/liblocale_config-daaaa1299af9fb6f.rmeta --cap-lints allow -L native=/private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-newsboat-2.21.drv-0/source/target/release/build/gettext-sys-d162d66149a94350/out/lib`
error: could not find native static library `intl`, perhaps an -L flag is missing?

error: aborting due to previous error

error: could not compile `gettext-sys`.

Caused by:
  process didn't exit successfully: `rustc --crate-name gettext_sys /private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-newsboat-2.21.drv-0/newsboat-2.21-vendor.tar.gz/gettext-sys/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -Cembed-bitcode=no --cfg 'feature="gettext-system"' -C metadata=00750fbde98dd8d4 -C extra-filename=-00750fbde98dd8d4 --out-dir /private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-newsboat-2.21.drv-0/source/target/release/deps -C linker=/nix/store/sw7b2gcklaj3iy5ikv7ag163bpry3ivb-clang-wrapper-7.1.0/bin/cc -L dependency=/private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-newsboat-2.21.drv-0/source/target/release/deps --cap-lints allow -L native=/private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-newsboat-2.21.drv-0/source/target/release/build/gettext-sys-d162d66149a94350/out/lib -l framework=CoreFoundation -l dylib=iconv -l static=intl` (exit code: 1)
warning: build failed, waiting for other jobs to finish...
error: build failed
make: *** [Makefile:108: target/release/libnewsboat.a] Error 101
builder for '/nix/store/bibz7681a2kfi4nmcn4gb494q68xil8z-newsboat-2.21.drv' failed with exit code 2
error: build of '/nix/store/bibz7681a2kfi4nmcn4gb494q68xil8z-newsboat-2.21.drv' failed
```
