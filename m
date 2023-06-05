From: "f0x52" <f0x52@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: fix init db on remote postgresql
Date: Mon, 05 Jun 2023 12:56:08 +0000
Message-ID: <117126.c1576750168@nixpkgs.nixlore.dev>
In-Reply-To: <117126@nixpkgs.nixlore.dev>
References: <117126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117126#issuecomment-1576750168
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These changes have made the Mastodon module much more opinionated than it used to be:
- [this assertion](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/web-apps/mastodon.nix#L570) prevents configuration with `createLocally = false` and `host = "/run/postgresql"`, even though that's a perfectly valid setup. Workaround for now is setting `host = "/var/run/postgresql"`
- https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/services/web-apps/mastodon.nix#L657 forces the passwordFile to be set (to /dev/null I guess?) even though it's not needed, like when using peer auth
