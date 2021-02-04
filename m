From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Thu, 04 Feb 2021 00:32:07 +0000
Message-ID: <100655.c772932438@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-772932438
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I applied the idea to your changes [here](https://github.com/LuigiPiucco/nixpkgs/tree/pressure-vessel). 64 bit games still work, but it just changed the error for 32 bit. Weirdly, everything seems to be properly copied by pressure-vessel, but wine can't load dinput8.dll.so. From running with `LD_DEBUG=all`, it can't find SDL2 in 32 bit mode.

~Digging a bit more, it seems that whatever cache is being mounted to our glibc has an entry for 64 bit SDL2 but not 32 bit.~ It does have a 32 bit entry. I don't know why its not finding it...
