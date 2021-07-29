From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation/containerd: do not wipe runtime directory on restart or stop
Date: Thu, 29 Jul 2021 15:42:57 +0000
Message-ID: <131966.c889254801@nixpkgs.nixlore.dev>
In-Reply-To: <131966@nixpkgs.nixlore.dev>
References: <131966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131966#issuecomment-889254801
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the value can either be `true` or `"yes"` 
```
nixos/modules/virtualisation/digital-ocean-config.nix
86:          RuntimeDirectoryPreserve = "yes";

nixos/modules/services/networking/pppd.nix
141:          RuntimeDirectoryPreserve = true;

nixos/modules/virtualisation/libvirtd.nix
224:        RuntimeDirectoryPreserve = "yes";

nixos/modules/services/web-servers/phpfpm/default.nix
276:          RuntimeDirectoryPreserve = true; # Relevant when multiple processes are running

nixos/modules/services/hardware/lirc.nix
74:        RuntimeDirectoryPreserve = true;
```
switch to true
