From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: handle watch-dir
Date: Sun, 16 Aug 2020 08:58:49 +0000
Message-ID: <95522.c674500685@nixpkgs.nixlore.dev>
In-Reply-To: <95522@nixpkgs.nixlore.dev>
References: <95522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95522#issuecomment-674500685
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because the user's settings may not define it, a default value must be added for watch-dir-enabled
> Also, a sensible default like `"${cfg.home}/Torrents"` or else, may be set for `watch-dir`.

There's an upstream default for `watch-dir` which is `"${cfg.home}/watchdir"` and it's `false` by default. I copied most of what you did with `incomplete-dir` for `watch-dir`, according to upstream's defaults, so I hope it should be OK now.

> Maybe using BindReadOnlyPaths= (instead of BindPaths=) would be enough for watch-dir to work correctly.

No, because after Transmission is adding a torrent, it renames the file with the `.added` suffix, so it should need write permissions as well.

> A rule r ${cfg.settings.watch-dir}, guarded by cfg.settings.watch-dir-enabled must also be added in transmission-daemon's AppArmor profile.

Agreed. I added this plus other checks based on `incomplete-dir`.
