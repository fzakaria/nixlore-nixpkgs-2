From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (complicated) GUI applications running through Rosetta segfault
Date: Tue, 07 Feb 2023 18:03:45 +0000
Message-ID: <209242.c1421225573@nixpkgs.nixlore.dev>
In-Reply-To: <209242@nixpkgs.nixlore.dev>
References: <209242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209242#issuecomment-1421225573
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discovered something interesting:

```
$ nix build nixpkgs#legacyPackages.x86_64-linux.rust.packages.prebuilt.cargo
$ /run/rosetta/rosetta $(patchelf --print-interpreter result/bin/.cargo-wrapped) result/bin/.cargo-wrapped --version
cargo 1.65.0 (4bc8f24d3 2022-10-20)

$ /run/rosetta/rosetta result/bin/.cargo-wrapped --version
Segmentation fault (core dumped)
```

It seems rosetta can't handle the interpreter being patched for dynamic libraries. Perhaps it doesn't use the `PT_INTERP` at all?

We could work around this by changing the binfmt. @flokli can you try the above commands for your programs and see if that resolves things?
