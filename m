From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compilation issue with linker search paths
Date: Tue, 17 Jan 2023 10:50:36 +0000
Message-ID: <139966.c1385222547@nixpkgs.nixlore.dev>
In-Reply-To: <139966@nixpkgs.nixlore.dev>
References: <139966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139966#issuecomment-1385222547
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A way to work around this is to not put `windows.pthreads` in the build inputs of the shell, but to set `CARGO_TARGET_X86_64_PC_WINDOWS_GNU_RUSTFLAGS`. This will tell Cargo to tell rustc about the directory containing `libpthread.a` for Windows, but only when actually building a crate for Windows.

```nix
CARGO_TARGET_X86_64_PC_WINDOWS_GNU_RUSTFLAGS = "-L native=${windows.pthreads}/lib";
```
