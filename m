From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: handle watch-dir
Date: Sun, 16 Aug 2020 08:06:47 +0000
Message-ID: <95522.c674495593@nixpkgs.nixlore.dev>
In-Reply-To: <95522@nixpkgs.nixlore.dev>
References: <95522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95522#issuecomment-674495593
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Indeed support for `watch-dir` is missing, thanks. I cannot test this PR right now, but I suppose that:
- Because the user's settings may not define it, a default value must be added for `watch-dir-enabled`.
- Also, a sensible default like `"${cfg.home}/Torrents"` or else, may be set for `watch-dir`.
- Maybe using `BindReadOnlyPaths=` (instead of `BindPaths=`) would be enough for `watch-dir` to work correctly.
- A rule `r ${cfg.settings.watch-dir},` guarded by `cfg.settings.watch-dir-enabled` must also be added in `transmission-daemon`'s AppArmor profile.
