From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigbee2mqtt: enable nixpkgs-update to find update script
Date: Mon, 07 Nov 2022 20:25:56 +0000
Message-ID: <200075.c1306146181@nixpkgs.nixlore.dev>
In-Reply-To: <200075@nixpkgs.nixlore.dev>
References: <200075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200075#issuecomment-1306146181
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update script needs to be runnable from the repo root, ideally from anywhere.

```
cd "$(dirname "$0")"
```

Then test using

```
nix-shell maintainers/scripts/update.nix --argstr package zigbee2mqtt
```
