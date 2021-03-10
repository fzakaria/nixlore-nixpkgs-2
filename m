From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: rework runCommand' into runCommandWith && expose
Date: Wed, 10 Mar 2021 18:57:33 +0000
Message-ID: <114694.c795912707@nixpkgs.nixlore.dev>
In-Reply-To: <114694@nixpkgs.nixlore.dev>
References: <114694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114694#issuecomment-795912707
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New stuff that works:
```nix
with (import ./. {});

runCommandWith {
  # llvm stdenv rebuild on master rn
  stdenv = (import <nixpkgs> {}).llvmPackages.stdenv;
  name = "lol";
} "echo $CC > $out"
# $out will be "clang"
```
```nix
with (import ./. {});

runCommandWith {
  name = "lol";
  derivationArgs = {
    passAsFile = [ "foo" ];
    foo = "bar";
  };
} "mv $fooPath $out"
# $out will be "bar"
```
