From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swift on nixos can't compile hello world: error: undefined reference to '__dso_handle'
Date: Mon, 25 Sep 2023 22:42:16 +0000
Message-ID: <242779.c1734561750@nixpkgs.nixlore.dev>
In-Reply-To: <242779@nixpkgs.nixlore.dev>
References: <242779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242779#issuecomment-1734561750
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, using `swift` instead of `swiftc` gets somewhere:
```console
$ nix shell nixpkgs#swift --command swift - <<< 'print("Hello world!")'
<unknown>:0: warning: glibc not found for 'x86_64-unknown-linux-gnu'; C stdlib may be unavailable
Hello world!
```
and I can confirm that including using `Foundation` and overriding `stdenv` also gets me a working nix develop environment (without the above error).

The nix-shell version:
```console
$ nix-shell -E "with import <nixpkgs> {}; pkgs.mkShell.override { inherit (pkgs.swift) stdenv; } { buildInputs = [ swift swiftPackages.Foundation ]; }" \
    --run "swift -" <<<'import Foundation; print("hello")'
$ ./main
hello
```
So I guess this can be closed? I mean it would be nice to be able to `nix shell nixpkgs#swift` and be off to the races, but this isn't too bad.
