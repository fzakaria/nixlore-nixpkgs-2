From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 13 Nov 2021 22:18:24 +0000
Message-ID: <133984.c968156282@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-968156282
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] Add linting from @SuperSandro2000 
- [X] Run `pkgs/applications/version-management/sourcehut/update.sh`. Note that this script requires a `NIX_PATH=` envvar to find `nixpkgs` which may not be the case for those configuring their system only with flake.nix. A more portable setup could be to use a [passthru.updateScript](https://github.com/NixOS/nixpkgs/blob/a0dbe47318bbab7559ffbfa7c4872a517833409f/pkgs/applications/video/mirakurun/default.nix#L77-L89). In the meantime one could:
```commands
$ nix shell -f . git mercurial common-updater-scripts
$ bash pkgs/applications/version-management/sourcehut/update.sh
```
