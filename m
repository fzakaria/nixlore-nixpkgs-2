From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nitter fails to load any twitter profile
Date: Mon, 27 Jun 2022 08:38:02 +0000
Message-ID: <179286.c1167055194@nixpkgs.nixlore.dev>
In-Reply-To: <179286@nixpkgs.nixlore.dev>
References: <179286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179286#issuecomment-1167055194
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the warning `trace: warning: The option `services.redis.enable' defined in `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/misc/nitter.nix' has been renamed to `services.redis.servers..enable'.` has nothing to do with your issue. Nitter correctly still use a global Redis instance.
This has not yet been fixed as Nitter does not support connecting to Redis using a Unix socket, so it won't be pretty if we want to have a specific Redis instance for Nitter.
