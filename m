From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: 0.17.0 -> 1.0.2
Date: Fri, 02 Apr 2021 17:07:04 +0000
Message-ID: <118303.c812620746@nixpkgs.nixlore.dev>
In-Reply-To: <118303@nixpkgs.nixlore.dev>
References: <118303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118303#issuecomment-812620746
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. On macos 10.14, this appears to build fine but results in an empty output directory:

```
...
...
   Compiling wasmer-wast v1.0.2 (/private/tmp/nix-build-wasmer-1.0.2.drv-0/source/tests/lib/wast)
    Finished release [optimized] target(s) in 13m 57s
     Running target/x86_64-apple-darwin/release/deps/compilers-253ebc36b42b816b

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

     Running target/x86_64-apple-darwin/release/deps/deprecated-c82060b8c9746c44

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

Finished cargoCheckHook
@nix { "action": "setPhase", "phase": "installPhase" }
installing
Executing cargoInstallHook
Finished cargoInstallHook
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
strip is /nix/store/s31f50385mj95q0ws54g2m3msxshvmkd-cctools-binutils-darwin-949.0.1/bin/strip
patching script interpreter paths in /nix/store/dnc6xwy245744rlbsiis2414ss2fqaq4-wasmer-1.0.2
```

Edit: hold on, I get the same empty directory on linux too.
