From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Sun, 19 Feb 2023 14:59:47 +0000
Message-ID: <212930.c1436011059@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#issuecomment-1436011059
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One idea I've had, that is very powerful in my view, is that we could have `config.services.seed-nixpkgs.enable = true`

This would seed a list of all of the FODs that are created from every `fetchFromBittorrent` function call in Nixpkgs. This means that NixOS can create a list of hashes to seed just from Nixpkgs. NixOS can seed Nixpkgs voluntarily, just because of the existence of this function, and a stack of all of its calls that occur in Nixpkgs.

In fact, `fetchFromBittorrent` could be used as a fall back fetcher. If I steal a bit of code from https://github.com/nix-how/marsnix it will be able to seed all of the FODs regardless of fetcher used, since they're content addressed, and we could seed those in the same way.

I see the addition of this function as laying the groundwork for such functionality.
