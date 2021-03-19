From: "klautcomputing" <klautcomputing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pulseaudio-modules-bt breaks pulseaudio
Date: Fri, 19 Mar 2021 19:49:11 +0000
Message-ID: <116956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116956
X-GitHub-Login: klautcomputing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Before getting into the weeds: This is about the autostart behavior, pulseaudio itself works fine.

I recently got a new machine: x1 nano and just copied my config: https://gist.github.com/klautcomputing/a04d32f22b6f9c340249c0586056cede over from my old x230. Unfortunately, pulseaudio doesn't autostart anymore which means I need to run `pulseaudio` after logging in to get it to start again, because somehow it fails:
```
systemctl --failed --user
  UNIT               LOAD   ACTIVE SUB    DESCRIPTION
● pulseaudio.service loaded failed failed Sound Service
● pulseaudio.socket  loaded failed failed Sound System
```
Here's my journal logs: https://gist.github.com/klautcomputing/e42ca2b760f3aa472e6189a3af59e5c7

I am running unstable:
```
nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
```

I noticed that:
```
cat /etc/pulse/client.conf
autospawn=no
```
Which as I understand controls the systemwide behavior.

**To Reproduce**
Steps to reproduce the behavior:
1. use my config
2. be on unstable
3. ???
4. no profit

**Expected behavior**
pulseaudio should autostart :smile: 

**Screenshots**
This is what I am seeing when I start `pavucontrol` after logging in and before running `pulseaudio` manually: https://ibb.co/qdZBX7M

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.6, NixOS, 21.05pre276515.1f77a4c8c74 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-21.05pre276515.1f77a4c8c74"`
 - channels(leex): `"home-manager-20.09, nixpkgs-unstable-21.05pre276390.2996d6df1de"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Any help is super welcome! :partying_face:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116956
