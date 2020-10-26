From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.installer crashes with "Killed"
Date: Mon, 26 Oct 2020 04:10:11 +0000
Message-ID: <101732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101732
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on master and `release-20.09`, `nixosTests.installer` just crashes with the error message "Killed"

```
[19:53:01] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix-build -A nixosTests.installer
Killed
```

EDIT:
looking at `dmesg`, it appears that the tests gets oom killed
```
[138162.538415] Out of memory: Killed process 7644 (nix-build) total-vm:6261432kB, anon-rss:6095456kB, file-rss:0kB, shmem-rss:0kB, UID:1000 pgtables:12088kB oom_score_adj:0
[138162.660588] oom_reaper: reaped process 7644 (nix-build), now anon-rss:0kB, file-rss:0kB, shmem-rss:0kB
```
Appears that the evaluation is spiking to 6GB+, and then gets oom_killed.

EDIT 2:
I can run it on my server, which has 256GB. I guess 16GB with apps running isn't enough RAM :(

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101732
