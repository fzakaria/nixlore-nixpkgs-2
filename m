From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken Nixops builds when documentation is enabled
Date: Wed, 17 Mar 2021 21:08:43 +0000
Message-ID: <116668.c801444336@nixpkgs.nixlore.dev>
In-Reply-To: <116668@nixpkgs.nixlore.dev>
References: <116668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116668#issuecomment-801444336
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran bisect on nixpkgs, points to nextcloud commit (from f137bcd5c92 back to a2040f5)
```
git bisect start
# good: [a2040f58f31c6167fa3a877d49660420a0dfe71a] Merge pull request #114451 from adisbladis/libgccjit-darwin
git bisect good a2040f58f31c6167fa3a877d49660420a0dfe71a
# bad: [f137bcd5c92906ae0f924769a95b8c8e6602f90b] awscli: 1.19.27 -> 1.19.29
git bisect bad f137bcd5c92906ae0f924769a95b8c8e6602f90b
# bad: [f38b9b258f3f4db5ecf7dd27a7d5b48f23202843] Merge pull request #113714 from ilian/steam-firewall
git bisect bad f38b9b258f3f4db5ecf7dd27a7d5b48f23202843
# good: [28360094d87a15cfe9ef67c51380713a9bafec47] pythonPackages.sfepy: 2019.4 -> 2020.4
git bisect good 28360094d87a15cfe9ef67c51380713a9bafec47
# bad: [09cf3142e0d1a67830fdd39341bdac4f3a75f39b] Merge master into staging-next
git bisect bad 09cf3142e0d1a67830fdd39341bdac4f3a75f39b
# bad: [2c0e6a0e69af6c9a132f93d8500d50606e074f1f] Merge pull request #114586 from hjones2199/indi-full
git bisect bad 2c0e6a0e69af6c9a132f93d8500d50606e074f1f
# good: [2afe5198cdd1b7f59f07ddcb9ea4438119890c0c] Merge pull request #114283 from zseri/zs-apc-spdu-ctl
git bisect good 2afe5198cdd1b7f59f07ddcb9ea4438119890c0c
# bad: [f4bfd7512879573461f6b92ce8b2a826e5e5d27b] Merge pull request #115141 from TredwellGit/electron_12
git bisect bad f4bfd7512879573461f6b92ce8b2a826e5e5d27b
# good: [6402bee9d4ace8edb050b08d49fdc4b69f45f07e] Merge pull request #113203 from leonardp/ceph-fix
git bisect good 6402bee9d4ace8edb050b08d49fdc4b69f45f07e
# good: [4003206152592b239d8bd02dca4fdb3966a880d8] Merge pull request #115131 from adisbladis/emacs-pdf-tool-darwin
git bisect good 4003206152592b239d8bd02dca4fdb3966a880d8
# bad: [b1ef946de6c436a3544bb19c0665a2622de8a06e] nextcloud19: update todo note
git bisect bad b1ef946de6c436a3544bb19c0665a2622de8a06e
# bad: [b1f65920c357b5cdde7123fabdc7a2af4d07f93e] nixos/nextcloud: add `defaultPhoneRegion` option for v21
git bisect bad b1f65920c357b5cdde7123fabdc7a2af4d07f93e
# bad: [f7011c70f30acf0fe5a229b77e4ad22041b8872e] nextcloud21: init at 21.0.0, set as default version
git bisect bad f7011c70f30acf0fe5a229b77e4ad22041b8872e
# first bad commit: [f7011c70f30acf0fe5a229b77e4ad22041b8872e] nextcloud21: init at 21.0.0, set as default version
```
