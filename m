From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sun, 28 Jan 2024 19:06:56 +0000
Message-ID: <259629.c1913692522@nixpkgs.nixlore.dev>
In-Reply-To: <259629@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#issuecomment-1913692522
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `version` attributes should be `<latest version>-unstable-<YYYY-MM-DD>`, see [/pkgs/README.md#package-naming](https://github.com/NixOS/nixpkgs/blob/0e03f6a2d4d9eacdab1ff8d19b65c7950d580229/pkgs/README.md#package-naming).

While this is what the file says, it seems very unpopular in the repository as is and also the [nixpkgs doc contains](https://nixos.org/manual/nixpkgs/unstable/#ssec-dart-flutter) an example just using a "unstable-\<yyyy-mm-dd\>" version (the *only* example with unstable version!).
```console
$ git grep -l 'version.*=.*"[[:digit:]].*unstable' pkgs/*.nix  | wc -l
103
$ git grep -l 'version.*=.*"unstable' pkgs/*.nix |  wc -l
1518
```
I, therefore, favor finally merging these changes and let someone else cleanup the unstable versions nixpkgs-wide and in the documentation if it is regarded as relevant, or change the readme to reflect the widely used version name scheme.
