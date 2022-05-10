From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Tue, 10 May 2022 12:52:53 +0000
Message-ID: <172320.c1122352019@nixpkgs.nixlore.dev>
In-Reply-To: <172320@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#issuecomment-1122352019
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No glob issues, just variable expansion and tilde expansion. Using `wordexp` would be a good idea, but it doesn't cover parameter expansions like `"\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"`. I'm not sure what the best way would be to provide the same flexibility as shell wrappers in binary wrappers.
