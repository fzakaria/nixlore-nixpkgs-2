From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/archisteamfarm: init; ASF-ui: init; ArchiSteamFarm: 5.1.5.3 -> 5.2.0.10 & fix build on aarch-64
Date: Sat, 04 Dec 2021 19:21:49 +0000
Message-ID: <148541.rc762457421@nixpkgs.nixlore.dev>
In-Reply-To: <148541.rc762431865@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev> <148541.rc762431865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541#discussion_r762457421
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -0,0 +1,200 @@
> [...]
> +        };
> +
> +        preStart = ''
> +          set -x
> +          # we remove config to have no complexity when creating the required files/directories
> +          mkdir config || true
> +          rm -rf config/*.json
> +          rm -rf www

How can I get the real name of a file in the nix store at runtime? Having bots that are named \<sha\>-name-of-bot is a bit awkward
This is what I currently changed: http://0x0.st/-hxH.txt
```
# ls -1 config/
7jhdd88snd25m2n2pz8l434a1nlqd2nf-acc1.json
l6fjn0ph5ars4m3vvv6nxskdcw0n070w-acc2.json
```
And this what my config directory looks like
