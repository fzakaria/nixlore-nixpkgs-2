From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: add support for geolocation databases
Date: Wed, 19 Jul 2023 04:33:49 +0000
Message-ID: <244129.c1641396404@nixpkgs.nixlore.dev>
In-Reply-To: <244129@nixpkgs.nixlore.dev>
References: <244129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244129#issuecomment-1641396404
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the code to let dae use geolocation databases. It's mostly copied from `v2ray/default.nix`, but I didn't add support to override assets because of the way dae searches assets:

1. If `DAE_LOCATION_ASSET` is set, dae expects them to be in that directory, it won't search sub-directories.
2. If `XDG_DATA_DIRS` is set, dae expects them to be in `$XDG_DATA_DIRS/dae`.

I can't really find a nice way to make dae use other databases like `sing-geoip`.
