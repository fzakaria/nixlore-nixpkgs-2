From: "cinnxio" <cinnxio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3-cryptography 64bit -> 32bit cross
Date: Fri, 30 Aug 2024 23:22:01 +0000
Message-ID: <246534.c2322593415@nixpkgs.nixlore.dev>
In-Reply-To: <246534@nixpkgs.nixlore.dev>
References: <246534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246534#issuecomment-2322593415
X-GitHub-Login: cinnxio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having the same issue when installing quickemu. Linked issues in other threads didn't seem to provide a fix for the end user 
`> Executing maturinBuildHook
       > ++ env CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CC_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CXX_X86_64_UNKNOWN_LINUX_GNU=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ CARGO_TARGET_X86_64_UNKNOWN_LINUX_GNU_LINKER=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc CARGO_BUILD_TARGET=x86_64-unknown-linux-gnu HOST_CC=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/cc HOST_CXX=/nix/store/lbk30k56awz9vz9qpid93fkjns0xwlhd-gcc-wrapper-13.3.0/bin/c++ maturin build --jobs=20 --offline --target x86_64-unknown-linux-gnu --manylinux off --strip --release --out /build/cryptography-40.0.1/dist
       > 💥 maturin failed
       >   Caused by: Can't find /build/cryptography-40.0.1/Cargo.toml (in /build/cryptography-40.0.1)
       For full logs, run 'nix log /nix/store/vyizb4f7y4885fmg2nzg3l78axmswyni-python3.11-cryptography-40.0.1.drv'. `

nix-shell -p nix-info --run "nix-info -m":
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.46, NixOS, 24.11 (Vicuna), 24.11.20240815.8b90819`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/pwwns4fq736wqpmf5xfsxds4kh4f580w-source`
