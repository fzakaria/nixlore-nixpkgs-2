From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: psst: displays a blank screen on KDE Wayland
Date: Wed, 26 Jun 2024 07:20:06 +0000
Message-ID: <220297.c2190994288@nixpkgs.nixlore.dev>
In-Reply-To: <220297@nixpkgs.nixlore.dev>
References: <220297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220297#issuecomment-2190994288
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was reminded of this issue and found something related on druid's repo https://github.com/linebender/druid/issues/2396

Adding `"x11"` to druid-shell's features in `psst-gui/Cargo.toml`, regenerating the lockfile, producing a patch file, and modifying the derivation makes psst work on KDE Wayland. Alternatively as mentioned before `GDK_BACKEND=x11` also works.

EDIT: My branch for the fix: https://github.com/dacioromero/nixpkgs/tree/psst-x11. I'm not sure which route is better or if this should be fixed upstream
