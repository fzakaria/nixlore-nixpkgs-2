From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MythTV was not compiled with HDHOMERUN support
Date: Sun, 05 May 2024 05:21:49 +0000
Message-ID: <212349.c2094637600@nixpkgs.nixlore.dev>
In-Reply-To: <212349@nixpkgs.nixlore.dev>
References: <212349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212349#issuecomment-2094637600
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@acarrico fyi... 

You'll most likely need to add the workaround from #223177 to actually get your tuner to detect:
```nix
networking.firewall.extraCommands = "iptables -I nixos-fw -p udp --sport 65001 -j nixos-fw-accept"; # libhdhomerun
```
