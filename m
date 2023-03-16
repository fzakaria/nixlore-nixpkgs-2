From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: Without `dontStrip = true;`, PE executables have their timestamps updated during build, breaking reproducibility
Date: Thu, 16 Mar 2023 07:41:10 +0000
Message-ID: <221419.c1471459090@nixpkgs.nixlore.dev>
In-Reply-To: <221419@nixpkgs.nixlore.dev>
References: <221419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221419#issuecomment-1471459090
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few speculations:

- one of points where `linux` and drawin` differ on `nixpkgs` is `GNU binutils` vs `llvm binutils`: they probably differ in how timestamps are embedded into original file and how they update it on strip.
- Other build systems and generator tools usually use `SOURCE_DATE_EPOCH` variable to embed reproducible timestamps. If `GNU binutils` or `llvm binutils` don't use it that would be one way to stabilize the output.
- Non-zero timestamp might be fine if it's based on `SOURCE_DATE_EPOCH`. Unstable timestamp is more worrying. `nix build --rebuild` can detect that as well.
- `golang` uses it's own toolchain to generate binaries, can you reproduce the same with a simple `.c` example that consists of `int main(){}`?
