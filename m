From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zig: builds for -march=native by default
Date: Sun, 27 Nov 2022 17:01:11 +0000
Message-ID: <185665.c1328295046@nixpkgs.nixlore.dev>
In-Reply-To: <185665@nixpkgs.nixlore.dev>
References: <185665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185665#issuecomment-1328295046
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to make sure if `-Dcpu=baseline` really is the right way to address this. Does this work when cross-compiling Zig packages with Nix?

I tried building `ncdu` for `aarch64-linux` and the 1.x version (the non-Zig version) worked fine when called with `qemu` but the `2.x` version gave me this error:
```
ld.lld: error: /build/ncdu-2.1.2/zig-cache/o/38c185940cff86169251500b2f734d09/ncdu.o is incompatible with elf64-littleaarch64
```
I'm not sure if I even did the cross-compilation correctly though, based it on the expression from https://nixos.wiki/wiki/Cross_Compiling and did something like:
```nix
with import <nixpkgs> {
  crossSystem = {
    config = "aarch64-unknown-linux-gnu";
  };
};

mkShell {
  buildInputs = [ ncdu ncdu_1 ];
}
```
