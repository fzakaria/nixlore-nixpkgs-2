From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.tor.settings.RejectPlaintextPorts broken with multiple ports
Date: Fri, 19 Nov 2021 22:41:08 +0000
Message-ID: <146691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146691
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
RejectPlaintextPorts generates each port on an extra line in config, but manual says it should be one line:

    RejectPlaintextPorts port,port,...


### Steps to reproduce

    services.tor.settings.RejectPlaintextPorts = [ 23 80 ];

leads to two lines in torrc

    RejectPlaintextPorts 23
    RejectPlaintextPorts 80

and the warning

    [warn] Option 'RejectPlaintextPorts' used more than once; all but the last value will be ignored.

resulting in Port 23 not being rejected

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 21.05.4116.46251a79f75 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.4116.46251a79f75"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146691
