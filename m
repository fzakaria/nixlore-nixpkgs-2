From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: change fallback dns servers
Date: Thu, 02 Jul 2020 18:14:21 +0000
Message-ID: <92061.r441922145@nixpkgs.nixlore.dev>
In-Reply-To: <92061@nixpkgs.nixlore.dev>
References: <92061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92061#pullrequestreview-441922145
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd prefer if we could do this via the module system (in [`resolved.conf`](https://systemd.network/resolved.conf.html)), instead of doing a world rebuild and baking this into the derivation.

Edit: It seems there's already `services.resolved.fallbackDns` - we could probably just specify another default here than an empty list, if it's desired.
