From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireguard systemd unit dependencies are broken
Date: Mon, 18 Oct 2021 22:27:44 +0000
Message-ID: <142152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142152
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Current wireguard-wgXX.service dependencies are as follows:
```
description = "WireGuard Tunnel - ${name}";
requires = [ "network-online.target" ];                                                                      
after = [ "network.target" "network-online.target" ];                                                        
wantedBy = [ "multi-user.target" ];                                                                          
```

Now it depends on network-online.target which I believe is wrong. The following is correct:
```
after = [ "network-pre.target" ];
before = [ "network-setup.target" ];
wantedBy = [ "network-setup.target" "network.target" ];
```

These settings allow wgXX interface to be brought up just like others. The other services that depend on network.target or network-online.target can now use wgXX interfaces. Similarly the following in the PeerUnit 

```
wantedBy = [ "multi-user.target" "wireguard-${interfaceName}.service" ];
```

can be altered by the following.

```
wantedBy = [ "network-online.target" "wireguard-${interfaceName}.service" ];
```

evrim.

```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.14.12, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11pre323695.9aeeb7574fb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142152
