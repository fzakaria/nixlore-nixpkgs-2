From: "Fedcomp" <Fedcomp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tor module is missing all client bridges functionality (can't use private bridges from tor project)
Date: Fri, 07 Jan 2022 23:53:56 +0000
Message-ID: <153921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153921
X-GitHub-Login: Fedcomp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Commit https://github.com/NixOS/nixpkgs/commit/0ccdd6f2b043e5123ffd1f76cd2187c39ce19b94 changed the way tor module works. While making tor config options typesafe, it also lost a way to specify custom config (services.tor.extraConfig).
In turn, it seems (from my point of view, looking at https://github.com/NixOS/nixpkgs/blob/21.11/nixos/modules/services/security/tor.nix) users cannot specify custom bridges anymore, and use client bridge functionaly to bypass censorship in their countries.

I use following torrc config:
```
ExcludeExitNodes {fr}

UseBridges 1

ClientTransportPlugin obfs4 exec /usr/bin/obfs4proxy

Bridge obfs4 99.99.99.99:9999 somehash iat-mode=1
```
And it looks like none of these options can be expressed right now, in current tor module.
@ju1m i see you are current maintainer and the author of these changes. Is there a way for me to set custom config fow now, or use bridges? Or can it be added at some point to the module?
Right now i can't connect to tor directly, as all public bridges were banned in my country, so i specify them in bridge, and i consider this functionality to be very very important for using tor at all in censored countries.
ExcludeExitNodes also allows me not to land on the same country where external resources are banned (not to say about personal security concern).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153921
