From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blackd not working: "aiohttp dependency is not installed"
Date: Thu, 06 Apr 2023 15:54:03 +0000
Message-ID: <224991.c1499285583@nixpkgs.nixlore.dev>
In-Reply-To: <224991@nixpkgs.nixlore.dev>
References: <224991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224991#issuecomment-1499285583
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/nixos-22.11/pkgs/development/python-modules/black/default.nix#L81

It's defined as part of the optional dependencies which won't be included if you install the package. I don't know how to install just one of the optionals but I know you can try `nix-shell -p python3Packages.black.all` which results in me being able to to execute the program:
```
$  blackd
blackd version 22.3.0 listening on localhost port 45484
```
