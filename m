From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/terminal-emulators: fix nonexistant `stdenv.lib` in maintainers
Date: Wed, 23 Mar 2022 23:49:49 +0000
Message-ID: <165435.c1076926216@nixpkgs.nixlore.dev>
In-Reply-To: <165435@nixpkgs.nixlore.dev>
References: <165435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165435#issuecomment-1076926216
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

before:
```
$ nix  eval -f nixpkgs nixosTests.terminal-emulators.kitty.meta.maintainers
error: attribute 'lib' missing

       at /Users/rhys/code/nixpkgs/nixos/tests/terminal-emulators.nix:115:15:

          114|   name = "terminal-emulator-${name}";
          115|   meta = with pkgs.stdenv.lib.maintainers; {
             |               ^
          116|     maintainers = [ jjjollyjim ];
(use '--show-trace' to show detailed location information)
```

after:
```
$ nix  eval -f nixpkgs nixosTests.terminal-emulators.kitty.meta.maintainers
[ { email = "jamie@kwiius.com"; github = "JJJollyjim"; githubId = 691552; name = "Jamie McClymont"; } ]
```

LGTM
