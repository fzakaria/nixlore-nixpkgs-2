From: "ldtjcdrs" <ldtjcdrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin.builder: Example flake throws `both null and not null` error on `system.nixos.revision`
Date: Tue, 08 Aug 2023 19:13:58 +0000
Message-ID: <229542.c1670154065@nixpkgs.nixlore.dev>
In-Reply-To: <229542@nixpkgs.nixlore.dev>
References: <229542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229542#issuecomment-1670154065
X-GitHub-Login: ldtjcdrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I am (check line 12): https://github.com/DavSanchez/nix-dotfiles/blob/feat/nixos-vms-on-darwin/hosts/darwin-builder.nix

Yeah, story checks out. You likely need to bootstrap the builder with
`nix run nixpkgs#darwin.linux-builder` if you're on unstable or `nix run nixpkgs#darwin.builder` the first time you run the flake.

See https://nixos.org/manual/nixpkgs/unstable/#sec-darwin-builder
