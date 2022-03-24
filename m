From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proper handover between systemds
Date: Thu, 24 Mar 2022 16:59:21 +0000
Message-ID: <165649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165649
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is part of the push to switch NixOS's stage 1 to systemd, see also [the project](https://github.com/NixOS/nixpkgs/projects/51).

## Issue description

We are currently switching from the stage 1 systemd to `stage-2-init.sh` (`$out/init`) which does some preparation and starts stage-2 systemd in the end.
The goal here is to not call the script as PID 1 but rather as a service to make it perform the preparations.
If the switchover to stage 2 systemd is performed by the stage 1 systemd directly, the state gets serialized and transferred between the systemds.
This should move the journal and also allows for persistent daemons between the two stages (for example iSCSI).

My current approach is to provide a second script that does everything that is still necessary (there will still be stuff to do like setting up /etc or /run/*-system) and call it in a chroot from stage 1 before switching to the second systemd instance.

#165453 was created to set the environment of stage 2 systemd without stage-2-init.sh which is a first step torwards the right direction.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165649
