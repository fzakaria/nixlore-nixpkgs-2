From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Mon, 30 May 2022 11:35:05 +0000
Message-ID: <173671.c1141047932@nixpkgs.nixlore.dev>
In-Reply-To: <173671@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#issuecomment-1141047932
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I am dumb but isn't it just:
```console
$ comm -12 <(git diff --name-only HEAD $(git merge-base HEAD master) | sort) <(git diff --name-only master $(git merge-base HEAD master) | sort)
pkgs/applications/terminal-emulators/contour/default.nix # update, not fixed
pkgs/development/compilers/smlnj/default.nix # rebased out
pkgs/development/libraries/liblouis/default.nix # rebased out
pkgs/development/libraries/physics/lhapdf/default.nix # rebased out
pkgs/development/python-modules/aws-lambda-builders/default.nix # seems unrelated
pkgs/development/python-modules/celery/default.nix # seems unrelated
pkgs/development/python-modules/pomegranate/default.nix # update, not fixed
pkgs/development/tools/azcopy/default.nix # update, not fixed
pkgs/tools/filesystems/genimage/default.nix # update, not fixed
pkgs/tools/networking/eternal-terminal/default.nix # update, not fixed
```
(that doesn't factor in packages fixed on master but not backported though and expects all changes on master to be fixes :( )
