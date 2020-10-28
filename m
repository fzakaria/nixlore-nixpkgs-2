From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aria2: refactor to avoid python2 dependency
Date: Wed, 28 Oct 2020 23:01:50 +0000
Message-ID: <101978.c718256849@nixpkgs.nixlore.dev>
In-Reply-To: <101978@nixpkgs.nixlore.dev>
References: <101978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101978#issuecomment-718256849
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested working on x86_64 Archlinux starting with an empty /nix directory. Managed to download a magnet torrent with the built aria2c.

Logs
```
$ sudo mount -t tmpfs -o size=20G tmpfs /nix && curl -L https://nixos.org/nix/install | sh && source ~/.nix-profile/etc/profile.d/nix.sh
$ nix-shell -p nixpkgs-review
$ nixpkgs-review pr 101978
(snip)
[7 built, 490 copied (1341.5 MiB), 297.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/101978
1 package marked as broken and skipped:
kiwix

6 packages built:
aria persepolis python37Packages.aria2p python38Packages.aria2p uget uget-integrator

$ aria2c 'magnet:?xt=urn:btih:dd8255ecdc7ca55fb0bbf81323d87062db1f6d1c&dn=Big+Buck+Bunny&tr=udp%3A%2F%2Fexplodie.org%3A6969&tr=udp%3A%2F%2Ftracker.coppersurfer.tk%3A6969&tr=udp%3A%2F%2Ftracker.empire-js.us%3A1337&tr=udp%3A%2F%2Ftracker.leechers-paradise.org%3A6969&tr=udp%3A%2F%2Ftracker.opentrackr.org%3A1337&tr=wss%3A%2F%2Ftracker.btorrent.xyz&tr=wss%3A%2F%2Ftracker.fastcast.nz&tr=wss%3A%2F%2Ftracker.openwebtorrent.com&ws=https%3A%2F%2Fwebtorrent.io%2Ftorrents%2F&xs=https%3A%2F%2Fwebtorrent.io%2Ftorrents%2Fbig-buck-bunny.torrent'

10/28 23:54:45 [NOTICE] Downloading 1 item(s)
10/28 23:54:45 [NOTICE] IPv4 DHT: listening on UDP port 6960
10/28 23:54:45 [NOTICE] IPv4 BitTorrent: listening on TCP port 6909
10/28 23:54:45 [NOTICE] IPv6 BitTorrent: listening on TCP port 6909
[#e226df 20KiB/20KiB(100%) CN:20 SD:1]                                                                                                                                                                                                                                                                                      
10/28 23:54:55 [NOTICE] Download complete: [MEMORY][METADATA]Big+Buck+Bunny
[#a6cd3e SEED(0.0) CN:1 SD:0]                                                                                                                                                                                                                                                                                               
10/28 23:55:40 [NOTICE] Shutdown sequence commencing... Press Ctrl-C again for emergency shutdown.
10/28 23:55:40 [NOTICE] Download complete: Big Buck Bunny
10/28 23:55:40 [NOTICE] Your share ratio was 0.0, uploaded/downloaded=0B/263MiB

Download Results:
gid   |stat|avg speed  |path/URI
======+====+===========+=======================================================
e226df|OK  |       0B/s|[MEMORY][METADATA]Big+Buck+Bunny
a6cd3e|OK  |    11MiB/s|Big Buck Bunny/Big Buck Bunny.en.srt (2more)

Status Legend:
(OK):download completed.
```
