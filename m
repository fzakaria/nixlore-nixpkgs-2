From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Tue, 10 May 2022 13:02:08 +0000
Message-ID: <172320.c1122360069@nixpkgs.nixlore.dev>
In-Reply-To: <172320@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#issuecomment-1122360069
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No glob issues, just variable expansion and tilde expansion. Using `wordexp` would be a good idea, but it doesn't cover parameter expansions like `"\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}"`. I'm not sure what the best way would be to provide the same flexibility as shell wrappers in binary wrappers.

Huh... I think the easiest way would be to have something like (pseudo-code) `output = popen("sh -c "echo \''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=UseOzonePlatform --ozone-platform=wayland}}", "w");` and the passing the result to the `exec`.

Yeah, this is ugly and it is kinda against the original idea of the `makeBinaryWrapper`, but maybe we could have this behind a flag (e.g.: `parse_in_shell`) so we can still avoid using shell in the majority of the cases.

Ideally we would parse those environment variables in someway, however this can be very trick since shell variables are really flexible. We can still implement a small subset, or even maybe a small DSL for those cases.
