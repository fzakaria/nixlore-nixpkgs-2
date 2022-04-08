From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golint package doesn't build
Date: Fri, 08 Apr 2022 15:44:55 +0000
Message-ID: <167717.c1093021934@nixpkgs.nixlore.dev>
In-Reply-To: <167717@nixpkgs.nixlore.dev>
References: <167717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167717#issuecomment-1093021934
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisection took a while, as it had to compile GCC and systemd from scratch a couple of times…

https://github.com/nixos/nixpkgs/commit/8b5a7940b0cd1f6f232933099f12f383c3b3c32a:
```
8b5a7940b0cd1f6f232933099f12f383c3b3c32a is the first bad commit
commit 8b5a7940b0cd1f6f232933099f12f383c3b3c32a
Author: Manuel Mendez <mmendez534@gmail.com>
Date:   Fri Feb 25 17:06:28 2022 -0500

    go: Bunch of fixes when using excludedPackages and other bits
    
    Few things going on in this commit:
    
    Do not print "Building subPakage $pkg" message if actually going to skip the
    package. This was confusing to me when I was trying to figure out how to set
    excludedPackages and seeing the "Building subpackage $pkg" messages for
    packages I wanted to skip. Turns out this messages was being printed before
    checking if we actually wanted to build the package and not necessarily that my
    excludedPackages was wrong.
    
    Make go-packages look a little bit more like go-modules, by adding testdata to
    the default list of excluded packages.
    
    This commit also does some setup outside the buildGoDir function so that we
    avoid checking `excludedPackages` for every package and cut down the number
    of grep calls by half since we always want at least one grep for the default
    excludedPackages, might as well just add to the patterns being checked.
    
    Finally, adds documentation for usage of excludedPackages and subPackages. I
    had to read the implementation to figure out how to correctly use these
    function arguments since there was no documentation and different uses in the
    code base. So this commit documents usage of the arguments.

 doc/languages-frameworks/go.section.md           |  6 +++++-
 pkgs/development/go-modules/generic/default.nix  | 12 ++++++++++--
 pkgs/development/go-packages/generic/default.nix | 13 +++++++++++--
 3 files changed, 26 insertions(+), 5 deletions(-)
bisect found first bad commit
```
My assumption is, that it is related to the fact that the exclude mechanism has been changed here.

@mmlb any idea how to fix this?
