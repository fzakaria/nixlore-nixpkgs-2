From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroarch: add with{Assets,CoreInfo} options, libretro: unstable-2022-11-21 -> unstable-2022-12-20
Date: Wed, 21 Dec 2022 19:35:21 +0000
Message-ID: <206707.c1362003390@nixpkgs.nixlore.dev>
In-Reply-To: <206707@nixpkgs.nixlore.dev>
References: <206707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206707#issuecomment-1362003390
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Just tested this. It seems that RetroArch will not default back to the assets directory, so the situation is kinda messy. Probably will need to patch the RetroArch code itself for it to always look at the default directory, like we already do with the core info files.

I thought I remembered an upstream issue about this, but the closest I could find was https://github.com/libretro/RetroArch/issues/8637

(To me it's just mind boggling to have the app dump its currently built-in program paths into ~/.config/retroarch.cfg and have them stuck there forever, causing problems down the line. Nix gets hit hard, but the current design also prevents sharing user config with retroarch installed different places, e.g. flatpak vs distro.)
