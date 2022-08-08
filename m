From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfido2: 1.10.0 -> 1.11.0 and refactor to enable NFC support via pcsc
Date: Mon, 08 Aug 2022 23:59:56 +0000
Message-ID: <179472.c1208740523@nixpkgs.nixlore.dev>
In-Reply-To: <179472@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472#issuecomment-1208740523
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 3b9048a3cefb6e86af60348513624ea691cd7f41 broke cross-compilation because recursivePthLoader (which is only used for tests) doesn't cross-compile. Maybe that's the reason why it was conditional on doCheck? Now it's introduced in the closure for bluez and thus breaks a lot of downstream deps.
> 
> I can check if recursivePthLoader can be made to cross-compile properly, otherwise maybe we should revert that change that makes the test output unconditional?
> 
> cc @Artturin, maybe you have an idea?
> 
> ```
> patching sources
> updateAutotoolsGnuConfigScriptsPhase
> configuring
> no configure script, doing nothing
> building
> /nix/store/4f9yfmxslh79x3v3zdnxy4hb2k1hw6zb-stdenv-linux/setup: line 1397: /nix/store/p3v2zvs7mgrf22c0wqv3vjjqvw1va9n6-python3-aarch64-unknown-linux-gnu-3.10.6/bin/python3.10: cannot execute binary file: Exec format error
> ```
> 
> Seems possibly an easy fix but out of time for today :)



https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/recursive-pth-loader/default.nix

It's using ${python} which is for host
It should be using ${python.pythonForBuild}
