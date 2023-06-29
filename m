From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Thu, 29 Jun 2023 08:21:43 +0000
Message-ID: <239969.c1612616310@nixpkgs.nixlore.dev>
In-Reply-To: <239969@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#issuecomment-1612616310
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now using `meson.setupHook` and `mesonFlags`, the expression looks much cleaner, though still there is no `meson-python.setupHook`. I also added a better comment why we don't use `--config-settings=setup-args` and instead why we run `meson setup` manually. Once `pip` 23.1 or above lands in Nixpkgs, it shouldn't be hard to create `meson-python.setupHook` that will set `pipBuildFlags` with proper `--config-settings=setup-args` arguments.

@FRidh or @SomeoneSerge if you'd approve the changes, I can squash some of the commits and make the history cleaner as well.
