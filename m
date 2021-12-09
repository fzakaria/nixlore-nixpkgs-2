From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Modules opening firewall ports by default
Date: Thu, 09 Dec 2021 17:35:29 +0000
Message-ID: <149889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149889
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Certain NixOS modules open firewall ports by default. [According to the Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-modules) this is not desired behaviour, with an exception for sshd https://github.com/NixOS/nixpkgs/pull/75454#issuecomment-564573908.

This could break existing setups, so I would be interested to here from maintainers what the best mitigations would be e.g.
- Recording the changed default in release notes
- Warning at evaluation if `open{Ports|Firewall}` is not explicitly set for these services
- Gating the new default behaviour behind a `stateVersion` check

Known offending modules:
 - [x] services/networking/unifi.nix
 - [x] services/video/unifi-video.nix
 - [ ] services/networking/avahi-daemon.nix
 - [x] services/cluster/hadoop/hdfs.nix
 - [x] services/audio/snapserver.nix
 - [ ] services/networking/tailscale-derper.nix

## Notify Maintainers
@erictapen @pennae (unifi)
@rsynnest (unifi-video)
@tobim (snapserver)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/149889
