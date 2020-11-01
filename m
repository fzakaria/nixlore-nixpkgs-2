From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] ipfs: refactor {0.6, 0.7} -> 0.7
Date: Sun, 01 Nov 2020 23:42:17 +0000
Message-ID: <102400.c720170964@nixpkgs.nixlore.dev>
In-Reply-To: <102400@nixpkgs.nixlore.dev>
References: <102400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102400#issuecomment-720170964
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I am not familiar with etiquette regarding co-authored-by, I made that addition since you were the one making the recent versions changes on master this is syncing to.
```git log master -- pkgs/applications/networking/ipfs/
commit b75e4314544ae220a69d13fbd7676d85437fa15c
Author: Luflosi <luflosi@luflosi.de>
Date:   Wed Sep 23 12:14:14 2020 +0200

    ipfs: 0.6.0 -> 0.7.0
    
    https://github.com/ipfs/go-ipfs/releases/tag/v0.7.0
    
    Pinning go114 is no longer necessary with this version.

commit d385065f705d10ce7738ae4f025fa8a142d3a26c
Author: Luflosi <luflosi@luflosi.de>
Date:   Wed Sep 23 12:06:44 2020 +0200

    ipfs: avoid warning during build when moving directory
    
    Trying to move a directory into itself will result in a warning:
    mv: cannot move 'ipfs-src' to a subdirectory of itself, 'ipfs-src/ipfs-src'
    
    This can be prevented by excluding that directory.

commit 1a382e983f9db3ebfc8cf50c2aa036452ef931ee
Author: Luflosi <luflosi@luflosi.de>
Date:   Wed Sep 23 12:01:14 2020 +0200

    ipfs: remove executable bit from systemd units
    
    IPFS would complain with warnings like
    Configuration file /nix/store/...-ipfs-0.6.0/etc/systemd/system/ipfs.service is marked executable. Please remove executable permission bits. Proceeding anyway.
```
This commit was made via `git checkout master -- pkgs/applications/networking/ipfs/`
