From: "mateon1" <mateon1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: Add schema_version
Date: Sun, 30 Oct 2022 14:17:52 +0000
Message-ID: <176701.c1296271072@nixpkgs.nixlore.dev>
In-Reply-To: <176701@nixpkgs.nixlore.dev>
References: <176701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176701#issuecomment-1296271072
X-GitHub-Login: mateon1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks existing non-declarative setups.
A config that just specifies `services.adguardhome.enable = true;` fails to work, because the `cfg.settings` is no longer an empty map, so the assertions trigger.

My result of `nixos-rebuild switch`:
```
building Nix...                                                                                                                                                      
building the system configuration...                                                                                                                                 
error:                                                                                                                                                               
       Failed assertions:                                                                                                                                            
       - AdGuard setting dns.bind_host or dns.bind_hosts needs to be configured for a minimal working configuration                                                 
       - AdGuard setting dns.bootstrap_dns needs to be configured for a minimal working configuration                                                               
```

A nix-repl session shows that despite not configuring anything declaratively, the settings are not empty:
```
nix-repl> config.services.adguardhome.settings
{ bind_host = "0.0.0.0"; bind_port = 3000; schema_version = 14; }
```
