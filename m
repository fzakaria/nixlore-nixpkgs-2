From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BIND "dnssec-policy default" is a footgun with default NixOS settings
Date: Sun, 04 Dec 2022 02:12:36 +0000
Message-ID: <204391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204391
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
"dnssec-policy default" causes BIND to store the DNSSEC private key in ``config.bind.directory``, which is by default on the non-persistent tmpfs ``/run`` filesystem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install BIND with the default options and set up DNSSEC with "dnssec-policy default"
2. Reboot the server

BIND cannot find the DNSSEC private key anymore, generates a new one, increments the serial number and triggers a XFER.

Your DNS is now hosed until you upload new DS to the registrar and they propagate them. According to Murphy's law, the problem usually triggers during registrar maintainance.

### Expected behavior
One of these:
1. A strong warning in the documentation that ``config.bind.directory`` must be changed to a persistent location if you use DNSSEC (and possibly other features - I am not that familiar with BIND).
2. ``config.bind.directory`` pointing to a persistent location by default.
3. A Nix option to enable DNSSEC which automatically changes ``config.bind.directory`` to a persistent location.

@globin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204391
