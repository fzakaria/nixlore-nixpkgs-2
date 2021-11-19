From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a libretro maintainers team?
Date: Fri, 19 Nov 2021 14:24:55 +0000
Message-ID: <146402.c974116336@nixpkgs.nixlore.dev>
In-Reply-To: <146402@nixpkgs.nixlore.dev>
References: <146402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146402#issuecomment-974116336
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Can't upgrade to latest version because of an issue: [retroarch: 1.8.5 -> 1.9.2 #146295 (comment)](https://github.com/NixOS/nixpkgs/pull/146295#issuecomment-971536194)
> 
> * There are no core metadata (e.g.: https://github.com/libretro/libretro-super/blob/master/dist/info/mame_libretro.info). This is probably related to the issue above

As I suspected, the lack of core metadata was the reason why newer versions of RetroArch doesn't work. PR https://github.com/NixOS/nixpkgs/pull/146577 fixes both of those issues, and allow RetroArch to proper work (on the menu now it even shows things like the license of the core and as such, much nicer than before).

After #146577, I will probably start to package some missing cores (the idea is not to package everything, but some interesting cores like [DuckStation](https://www.libretro.com/index.php/new-playstation1-core-duckstation-now-available-for-retroarch/) are missing right now) and maybe work in a proper module (so I can solve one issue that #146577 introduces)?
