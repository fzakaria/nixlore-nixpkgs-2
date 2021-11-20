From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroArchCores: remove, retroarchFull: init, retroarch: use fixed paths on "libretro_info_path"
Date: Sat, 20 Nov 2021 19:14:54 +0000
Message-ID: <146714.c974698270@nixpkgs.nixlore.dev>
In-Reply-To: <146714@nixpkgs.nixlore.dev>
References: <146714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146714#issuecomment-974698270
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> BTW, I want to eventually solve this problem, however I am trying to ask upstream for help so we don't need to patch too much. See issue [libretro/RetroArch#13251](https://github.com/libretro/RetroArch/issues/13251) for details.

With commit ~~f69afeb~~ c0ffe63, I finally solved this issue. Now RetroArch completely ignores the value of `libretro_info_path` (it already ignored `libretro_directory`) is set on `retroarch.cfg`. Better yet, it always updates the value on the configuration file, so this is less confusing to the users.

WDYT @aanderse ? I think this solves most of the issues. I can also split this in another PR if you want.
