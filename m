From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.9.7p2 -> 1.9.8
Date: Tue, 14 Sep 2021 01:28:02 +0000
Message-ID: <137714.c918718066@nixpkgs.nixlore.dev>
In-Reply-To: <137714@nixpkgs.nixlore.dev>
References: <137714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137714#issuecomment-918718066
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137714` at b380df8c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- charliecloud <https://gist.github.com/2ae820b3876137cb7665747ba44ad38a>
- interlock <https://gist.github.com/2ce523859f503d7154f204bb538b4adb>
- lxqt.lxqt-sudo <https://gist.github.com/14df9dcc8040e8248a2366a4e6334795>
- passExtensions.pass-tomb <https://gist.github.com/a9a1234fc6d366fcc8526c1925846f04>
- qsudo <https://gist.github.com/f25709fbc8c6d9e6f69d1c1b54dc7d5a>
- sudo <https://gist.github.com/334cae8e0c4637404547ab7a50ea4583>
- tomb <https://gist.github.com/9e11a7a60d7637da5939e0bd3f500579>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137714` at 6a98f912 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- charliecloud
- interlock
- lxqt.lxqt-sudo
- passExtensions.pass-tomb
- qsudo
- sudo
- tests.trivial
- tomb

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`configureFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/security/sudo/default.nix:46:3:
```
   |
46 |   configureFlagsArray = [
   |   ^
```
