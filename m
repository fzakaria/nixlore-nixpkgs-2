From: "abeforgit" <abeforgit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_Package_=E2=80=98python-2.7.18.6=E2=80=99_in_cpython?= =?utf-8?q?/2.7/default.nix:341_is_marked_as_insecure,_refusing_to_evaluat?= =?utf-8?q?e.?=
Date: Tue, 10 Jan 2023 21:23:31 +0000
Message-ID: <210098.c1377885202@nixpkgs.nixlore.dev>
In-Reply-To: <210098@nixpkgs.nixlore.dev>
References: <210098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210098#issuecomment-1377885202
X-GitHub-Login: abeforgit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was in the same boat as you, while looking around I found this very handy tool: https://github.com/utdemir/nix-tree
you can pass `--derivation` as an option to look at build-time dependencies. (I recommend searching both with and without the flag) You can search with the `/` key and navigate with arrow keys or hjkl. Also useful is the `w` key which shows you the why-depends of the highlighted package, aka a list of all packages that depend on it.

Important: search for `python-2` and not `python2` ,which I did at first and lost me quite some time.

Also, in my case the culprit was a build dependency of  `nvtop`, which is quite a common tool to have so maybe it's the same for you

I did this after biting the bullet and rebuilding with the insecure package, but if you want to check your flake before building, you can use
`nix-tree <path to the dir that holds your flake.nix>#nixosConfigurations.<your system flake name>.config.system.build.toplevel --impure --derivation`
