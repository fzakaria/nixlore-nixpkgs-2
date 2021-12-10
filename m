From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] makeBinaryWrapper fixes for Darwin
Date: Fri, 10 Dec 2021 20:46:48 +0000
Message-ID: <150079.c991282823@nixpkgs.nixlore.dev>
In-Reply-To: <150079@nixpkgs.nixlore.dev>
References: <150079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150079#issuecomment-991282823
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, it seems like makeBinaryWrapper tests are now working on x86_64-linux, aarch64-linux and x86_64-darwin - and tests are running in OfBorg. For some reason the address sanitizer doesn't seem to cause build issues in the test, only when executed in a nix-shell.
```
$ env NIX_PATH=nixpkgs=$PWD nix-shell -p makeBinaryWrapper --run "makeWrapper /usr/local/bin/python3 a"
In file included from <built-in>:362:
<command line>:1:9: error: '_FORTIFY_SOURCE' macro redefined [-Werror,-Wmacro-redefined]
#define _FORTIFY_SOURCE 2
        ^
<built-in>:350:9: note: previous definition is here
#define _FORTIFY_SOURCE 0
        ^
1 error generated.
```
Regardless, I have now disabled the address sanitizer by default - and only enabled it in the tests. (undefined sanitizer is still enabled by default)

aarch64-darwin seems to fail due to something with [`CODESIGN_ALLOCATE`](https://logs.nix.ci/?key=nixos/nixpkgs.150079&attempt_id=cbc544bc-16f6-4da2-a853-e1ac962c2387). Since I don't have an M1-macbook it is difficult for me to debug what has happened here. Any ideas?
