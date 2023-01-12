From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin-emu-beta: 5.0-17269 -> 5.0-17995
Date: Thu, 12 Jan 2023 22:09:50 +0000
Message-ID: <210428.c1381048338@nixpkgs.nixlore.dev>
In-Reply-To: <210428@nixpkgs.nixlore.dev>
References: <210428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210428#issuecomment-1381048338
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that the dependency minizip-ng is not detected by CMake. Something should be done about this.

Probably because the `pkg-config` module for it is `minizip` instead of `minizip-ng`. Looks like something that should be fixed upstream in Dolphin, and hopefully minizip/minizip-ng version numbers never end up overlapping. For now this should be easy to substituteInPlace if you care about fixing it.
