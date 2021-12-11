From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: armv6l-linux sd images not building anymore
Date: Sat, 11 Dec 2021 03:40:47 +0000
Message-ID: <149904.c991437530@nixpkgs.nixlore.dev>
In-Reply-To: <149904@nixpkgs.nixlore.dev>
References: <149904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149904#issuecomment-991437530
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-build '<nixpkgs/nixos>' -I nixos-config=nixos/modules/...`

I think the issue here is that you are mixing a channel (`<nixpkgs/nixos>`) and a nixpkgs git checkout (`./nixos`) which are not necessarily compatible. Try using the local checkout for everything:

`nix-build ./nixos -I nixos-config=nixos/modules/...`
