From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.13.1 -> 1.13.2
Date: Thu, 19 Aug 2021 21:16:45 +0000
Message-ID: <134239.c902253637@nixpkgs.nixlore.dev>
In-Reply-To: <134239@nixpkgs.nixlore.dev>
References: <134239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134239#issuecomment-902253637
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 thanks.

For some reasons the tests fail to run.

```
[davidak@gaming:~/code/nixpkgs]$ nix run -f channel:nixos-unstable nixpkgs-review -c nixpkgs-review pr --post-result --token ****** -p nixosTests.unbound 134239
[7 copied (22.8 MiB), 22.8 MiB DL]
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/134239/head:refs/nixpkgs-review/1
remote: Enumerating objects: 751, done.
remote: Counting objects: 100% (500/500), done.
remote: Compressing objects: 100% (14/14), done.
remote: Total 751 (delta 492), reused 487 (delta 486), pack-reused 251
Empfange Objekte: 100% (751/751), 500.00 KiB | 2.98 MiB/s, fertig.
Löse Unterschiede auf: 100% (535/535), abgeschlossen mit 225 lokalen Objekten.
Von https://github.com/NixOS/nixpkgs
   9528fbb4835..a9c8d1940f9  staging    -> refs/nixpkgs-review/0
$ git worktree add /home/davidak/.cache/nixpkgs-review/pr-134239-1/nixpkgs a9c8d1940f9ac3c17a696d7b6fbe0abe66273401
Bereite Arbeitsverzeichnis vor (losgelöster HEAD a9c8d1940f9)
Aktualisiere Dateien: 100% (27452/27452), fertig.
HEAD ist jetzt bei a9c8d1940f9 Merge pull request #134212 from Stunkymonkey/yasm-pname-version
$ git merge --no-commit --no-ff 36e9d30c985ac248f9530f88f19ec717a52fd4e7
automatischer Merge von pkgs/tools/networking/unbound/default.nix
Automatischer Merge abgeschlossen; halte, wie gewünscht, vor dem Commit an
error: The attribute `linuxPackages_hardened_latest' was dropped because the hardened patches
       frequently lag behind the upstream kernel. In some cases this meant that this attribute
       had to refer to an older kernel[1] because the latest hardened kernel was EOL and
       the latest supported kernel didn't have patches.

       If you want to use a hardened kernel, please check which kernel minors are supported
       and use a versioned attribute, e.g. `linuxPackages_5_10_hardened'.

       [1] for more context: https://github.com/NixOS/nixpkgs/pull/133587
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/i7bsk2y671alb625minyzmx070qc2snm-nixpkgs-review-2.6.2/lib/python3.9/site-packages/nixpkgs_review/nix/evalAttrs.nix /tmp/tmp2di_c3nm) failed to run, /tmp/tmp2di_c3nm was stored inspection
https://github.com/NixOS/nixpkgs/pull/134239 failed to build
$ git worktree prune
```

```
[davidak@gaming:~/code/nixpkgs]$ nix run -f channel:nixos-unstable nixpkgs-review -c nixpkgs-review pr --post-result --token ****** -p unbound 134239
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/134239/head:refs/nixpkgs-review/1
$ git worktree add /home/davidak/.cache/nixpkgs-review/pr-134239-2/nixpkgs a9c8d1940f9ac3c17a696d7b6fbe0abe66273401
Bereite Arbeitsverzeichnis vor (losgelöster HEAD a9c8d1940f9)
Aktualisiere Dateien: 100% (27452/27452), fertig.
HEAD ist jetzt bei a9c8d1940f9 Merge pull request #134212 from Stunkymonkey/yasm-pname-version
$ git merge --no-commit --no-ff 36e9d30c985ac248f9530f88f19ec717a52fd4e7
automatischer Merge von pkgs/tools/networking/unbound/default.nix
Automatischer Merge abgeschlossen; halte, wie gewünscht, vor dem Commit an
error: The attribute `linuxPackages_hardened_latest' was dropped because the hardened patches
       frequently lag behind the upstream kernel. In some cases this meant that this attribute
       had to refer to an older kernel[1] because the latest hardened kernel was EOL and
       the latest supported kernel didn't have patches.

       If you want to use a hardened kernel, please check which kernel minors are supported
       and use a versioned attribute, e.g. `linuxPackages_5_10_hardened'.

       [1] for more context: https://github.com/NixOS/nixpkgs/pull/133587
(use '--show-trace' to show detailed location information)
nix --experimental-features nix-command --system x86_64-linux eval --json --impure --expr (import /nix/store/i7bsk2y671alb625minyzmx070qc2snm-nixpkgs-review-2.6.2/lib/python3.9/site-packages/nixpkgs_review/nix/evalAttrs.nix /tmp/tmpa59egkr4) failed to run, /tmp/tmpa59egkr4 was stored inspection
https://github.com/NixOS/nixpkgs/pull/134239 failed to build
$ git worktree prune
```

I think it's not related to the change.
