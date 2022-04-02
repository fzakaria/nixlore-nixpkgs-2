From: "demokritos" <demokritos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager wired connection settings are not applied
Date: Sat, 02 Apr 2022 09:41:54 +0000
Message-ID: <166915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166915
X-GitHub-Login: demokritos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I changed settings of wired connection in Gnome Control Center, but these settings are not applied.
If I turn off the connection, it creates another connection. If I set the connection not to make the default route, it does not obey this and makes another default route so that I have two default routes.

### Steps To Reproduce
Steps to reproduce the behavior:
1. put lan jack to your computer
2. In gnome-control-center, turn off the connection
3. If another connection is created, select the previous connection
4. Edit the connection, check "Use this connection only for resources on its network" in ipv4 and ipv6 tabs (not to make default route)
5. restart NetworkManager.service
6. check routing table by `ip r` in terminal

### Expected behavior
2 -> it should not create another connection, just turn off the connection
6 -> there should be no default route to the wired connection device

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.0-zen1, NixOS, 22.05 (Quokka), 22.05pre365028.710fed5a248`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos"`
 - channels(esrevinu): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166915
