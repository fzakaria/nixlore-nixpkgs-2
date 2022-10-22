From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: module: rmem_max default
Date: Sat, 22 Oct 2022 14:12:45 +0000
Message-ID: <196311.c1287804747@nixpkgs.nixlore.dev>
In-Reply-To: <196311@nixpkgs.nixlore.dev>
References: <196311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196311#issuecomment-1287804747
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ grep -inR "net.core.rmem_max" nixos/modules/                                                                                                                
nixos/modules/services/network-filesystems/ipfs.nix:212:    boot.kernel.sysctl."net.core.rmem_max" = mkDefault 2500000;
nixos/modules/services/torrent/transmission.nix:434:        "net.core.rmem_max" = mkDefault "4194304"; # 4MB
nixos/modules/services/databases/aerospike.nix:139:        if [ $(echo "$(cat /proc/sys/net/core/rmem_max) < 15728640" | ${pkgs.bc}/bin/bc) == "1" ]; then
nixos/modules/services/databases/aerospike.nix:140:          echo "increasing socket buffer limit (/proc/sys/net/core/rmem_max): $(cat /proc/sys/net/core/rmem_max) -> 15728640"
nixos/modules/services/databases/aerospike.nix:141:          echo 15728640 > /proc/sys/net/core/rmem_max
nixos/modules/services/networking/jitsi-videobridge.nix:273:    boot.kernel.sysctl."net.core.rmem_max" = mkDefault 10485760;
```
Only a few modules set that so chance the average user runs into conflict is very low. LGTM 👍
