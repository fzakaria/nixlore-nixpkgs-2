From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwgen_secure: fix missing words.txt
Date: Thu, 24 Feb 2022 22:22:25 +0000
Message-ID: <161585.c1050321401@nixpkgs.nixlore.dev>
In-Reply-To: <161585@nixpkgs.nixlore.dev>
References: <161585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161585#issuecomment-1050321401
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary is called `spwgen`. The path/attribute name of the package is `pwgen-secure`.

This so the path is `/nix/store/path-to-pwgen-secure/bin/spwgen`.

Because the meta.mainProgram attribute isn't set, you can't use nix run. You can however use `nix shell`.
```
$ nix run pkgs#pwgen-secure
error: unable to execute '/nix/store/78ym0d5b4ik3rrni53cqrfpyky9hxbvh-pwgen-secure-0.9.1/bin/pwgen-secure': No such file or directory
$ nix shell nixpkgs#pwgen-secure -c spwgen                                                       
usage: spwgen [ -v ... ] [options] <class> [<class-option>]
```
