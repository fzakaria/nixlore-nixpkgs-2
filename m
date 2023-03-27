From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gscan2pdf
Date: Mon, 27 Mar 2023 21:15:06 +0000
Message-ID: <223446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223446
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-build -A gscan2pdf`

### Build log

https://gist.github.com/flokli/b147c4b9cab81535b306ba21cc5a14ce

### Additional context

Bisected:
```
# status: waiting for both good and bad commits
# good: [932391ea3a15bd19bce81c4d967758f562e77e6a] python310Packages.aio-pika: 9.0.4 -> 9.0.5
git bisect good 932391ea3a15bd19bce81c4d967758f562e77e6a
# status: waiting for bad commit, 1 good commit known
# bad: [4bb072f0a8b267613c127684e099a70e1f6ff106] Merge pull request #223430 from asymmetric/docs-team
git bisect bad 4bb072f0a8b267613c127684e099a70e1f6ff106
# good: [6f4400f8fd79756f2a90952e1bc7520056fa1d44] darwin.Csu: disable parallel installing
git bisect good 6f4400f8fd79756f2a90952e1bc7520056fa1d44
# good: [05dbf8731ba4ac7805f7a16ac21cfd5ad1f5355b] Merge pull request #221987 from Pheoxy/linux_xanmod
git bisect good 05dbf8731ba4ac7805f7a16ac21cfd5ad1f5355b
# bad: [9c7e5c7c532d88f194a96d7711c580b363e556b4] python3Packages.pymoo: 0.6.0 -> 0.6.0.1 (#223332)
git bisect bad 9c7e5c7c532d88f194a96d7711c580b363e556b4
# bad: [b5a0065d7291fd9202599ec35d6b68bc64830ffd] Merge pull request #221710 from malob/update-signalbackup-tools
git bisect bad b5a0065d7291fd9202599ec35d6b68bc64830ffd
# good: [c39e3d9b74b955dbc03a59701513b9239f6de9bf] Merge pull request #221546 from NixOS/r-updates
git bisect good c39e3d9b74b955dbc03a59701513b9239f6de9bf
# good: [2d30d94721f14b4a799743a8955b4e2ed4b50576] Merge pull request #222784 from mweinelt/quart
git bisect good 2d30d94721f14b4a799743a8955b4e2ed4b50576
# good: [8170949e3a2ca93be040516bd66e642c08dbab06] Merge pull request #222973 from r-ryantm/auto-update/docker-compose
git bisect good 8170949e3a2ca93be040516bd66e642c08dbab06
# bad: [38ebcac57c706a6b35da3a34bec4ca643d80923e] Merge pull request #223277 from dotlambda/imagemagick-7.1.1-5
git bisect bad 38ebcac57c706a6b35da3a34bec4ca643d80923e
# bad: [e6145346d3a745536a1b79bc983c7fda43e8fdcc] imagemagick: 7.1.1-4 -> 7.1.1-5
git bisect bad e6145346d3a745536a1b79bc983c7fda43e8fdcc
# first bad commit: [e6145346d3a745536a1b79bc983c7fda43e8fdcc] imagemagick: 7.1.1-4 -> 7.1.1-5
```
```
e6145346d3a745536a1b79bc983c7fda43e8fdcc is the first bad commit
commit e6145346d3a745536a1b79bc983c7fda43e8fdcc
Author: Robert Schütz <nix@dotlambda.de>
Date:   Sun Mar 26 09:58:35 2023 -0700

    imagemagick: 7.1.1-4 -> 7.1.1-5
    
    Diff: https://github.com/ImageMagick/ImageMagick/compare/7.1.1-4...7.1.1-5

 pkgs/applications/graphics/ImageMagick/default.nix | 4 ++--
```
Introduced in https://github.com/NixOS/nixpkgs/pull/223277

### Notify maintainers

@dotlambda

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223446
