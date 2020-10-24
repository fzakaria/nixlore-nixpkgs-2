From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission daemon cannot connect to trackers on unstable channel
Date: Sat, 24 Oct 2020 04:16:17 +0000
Message-ID: <98904.c715670530@nixpkgs.nixlore.dev>
In-Reply-To: <98904@nixpkgs.nixlore.dev>
References: <98904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98904#issuecomment-715670530
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> edit: I believe this is caused by commit 2a49db6a89efb8825379aa2211b183f734164b31 since the daemon is able to connect to trackers again after I commented out the systemd service file hardenings introduced in that commit.

I haven't noticed such tracker problem yet, in @poscat0x04 case it looks like `libevent` is not able to setup its DNS machinery.
@poscat0x04 would you be able to tell us a bit more about your DNS resolver setup?
Also, would you be able to bisect at the option level to get a subset of options to relax? The usual suspect is `SystemCallFilter=`, but it can also be a missing `BindPaths=` due to `RootDirectory=`, or something else. For that you can download https://raw.githubusercontent.com/NixOS/nixpkgs/master/nixos/modules/services/torrent/transmission.nix in `/etc/nixos/transmission.nix`, edit it to comment options like: https://github.com/NixOS/nixpkgs/blob/ce89dd6819805b5dfdcbdadb1b896680af7e30b6/nixos/modules/services/torrent/transmission.nix#L243-L287 and put/merge in your `/etc/nixos/configuration.nix` :
```
disabledModules = [ "services/torrent/transmission.nix" ];
imports = [ ./transmission.nix ];
```
