From: "fakedrake" <fakedrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang-tools not properly wrapped
Date: Wed, 16 Jun 2021 21:24:46 +0000
Message-ID: <126873.c862737264@nixpkgs.nixlore.dev>
In-Reply-To: <126873@nixpkgs.nixlore.dev>
References: <126873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126873#issuecomment-862737264
X-GitHub-Login: fakedrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied the `clang-tools` temporarily in my project and I use  `mkShell` which seems to have worked. I use something along the lines of
```
$ nix-shell -E 'with import <nixpkgs> {}; let ct = callPackage /tmp/nixpkgs/pkgs/development/tools/clang-tools {llvmPackages=llvmPackages_11; stdenv=llvmPackages_11.stdenv;} ; in mkShell { buildInputs = [ ct ]; }'
```(For any inexperienced users looking at this the value of `-E` goes in the `shell.nix` file of your project). I will keep that until `nixpkgs-unstable` catches up because I see the latest build is [ATM](https://status.nixos.org/) older than the pull request. Thanks a lot for the help!
