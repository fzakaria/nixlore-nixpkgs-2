From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IOKit lacks `IOHIDCheckAccess` and associated enum members
Date: Thu, 20 Apr 2023 20:11:35 +0000
Message-ID: <227318.c1516887233@nixpkgs.nixlore.dev>
In-Reply-To: <227318@nixpkgs.nixlore.dev>
References: <227318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227318#issuecomment-1516887233
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried this shell.nix- same issue:
```nix
{
    pkgs ? import <nixpkgs> {}
}:

with pkgs; (mkShell.override { stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else clangStdenv; }) {
    packages = [
        cmake
        gnumake
        pkg-config
    ] ++ (if stdenv.isDarwin then [darwin.apple_sdk_11_0.IOKit] else [libusb]);
}
```
---

Output of `clang -E -v`:
```
clang version 11.1.0
Target: x86_64-apple-darwin
Thread model: posix
InstalledDir: /nix/store/f22xbkm1ml2wvimnhz97ikbaniv4695v-clang-11.1.0/bin
clang-11: warning: argument unused during compilation: '-fPIC' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-Wformat' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-Wformat-security' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-Werror=format-security' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-fstack-protector-strong' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '--param ssp-buffer-size=4' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-O2' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-U _FORTIFY_SOURCE' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-D _FORTIFY_SOURCE=2' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-mmacos-version-min=10.12' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-idirafter /nix/store/51rx9nx309hsl7m053pfhyakbxflbd0q-libSystem-11.0.0/include' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-frandom-seed=7w1xz6fbq3' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-isystem /nix/store/6l2c2cxx2vh2wiif3q2rhzma6lnp6901-gnumake-4.4/include' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-iframework /nix/store/wb2nzssmcdjc00djdvb42fjvn4plvsqc-apple-framework-IOKit/Library/Frameworks' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-isystem /nix/store/8p1kax7r4mljm5zc7q2z775qp0pp82c4-libcxx-11.1.0-dev/include' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-isystem /nix/store/xvmmz4gw840s2gvzvykbvzrx46q3mrmj-libcxxabi-11.1.0-dev/include' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-isystem /nix/store/1fphp4ld0v4476zmbzxniq0zfarycj1x-compiler-rt-libc-11.1.0-dev/include' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-iframework /nix/store/1ah9yw235zi4mq8c3zqip4jrvzpdnz0y-swift-corefoundation-unstable-2018-09-14/Library/Frameworks' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-isystem /nix/store/6l2c2cxx2vh2wiif3q2rhzma6lnp6901-gnumake-4.4/include' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-iframework /nix/store/wb2nzssmcdjc00djdvb42fjvn4plvsqc-apple-framework-IOKit/Library/Frameworks' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-isystem /nix/store/8p1kax7r4mljm5zc7q2z775qp0pp82c4-libcxx-11.1.0-dev/include' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-isystem /nix/store/xvmmz4gw840s2gvzvykbvzrx46q3mrmj-libcxxabi-11.1.0-dev/include' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-isystem /nix/store/1fphp4ld0v4476zmbzxniq0zfarycj1x-compiler-rt-libc-11.1.0-dev/include' [-Wunused-command-line-argument]
clang-11: warning: argument unused during compilation: '-iframework /nix/store/1ah9yw235zi4mq8c3zqip4jrvzpdnz0y-swift-corefoundation-unstable-2018-09-14/Library/Frameworks' [-Wunused-command-line-argument]
```
