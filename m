From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smplayer-skins
Date: Wed, 05 Jan 2022 15:09:49 +0000
Message-ID: <153251.c1005769006@nixpkgs.nixlore.dev>
In-Reply-To: <153251@nixpkgs.nixlore.dev>
References: <153251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153251#issuecomment-1005769006
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, NixOS has no such a concept of "fixed location for extra data". Every isolated skin would be installed in a different directory inside `/nix/store/`.

However, there are a couple of tools in Nixpkgs that create a link forest - they pick those directories and symlink them inside a new directory inside `/nix/store` too. Such symlink directory needs to be passed to smplayer in some way.

Indeed, the standard way to do such a thing is by creating a wrapper derivation that, ehr, wraps smplayer and its skins as if they were a new package. I did something similar to it a long time ago: 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/emulators/commanderx16/run.nix
