From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Sun, 14 Sep 2025 10:52:37 +0000
Message-ID: <239198.c3289441219@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-3289441219
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really convinced by this change. Browsers already cache assets and you can also configure nginx to cache assets (but you can easily break your instance on upgrade if your cache invalidation is not working), so the amount of on-the-fly compression should not be high. Even though it's optional, IMO this adds complexity without much benefit. You can also easily have this in your NixOS configuration by overriding the `services.nextcloud.package` option without needing this change in the module. So I'm not in favor of merging this, but it could be added to the docs instead.
