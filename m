From: "LuigiPiucco" <LuigiPiucco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Wed, 03 Feb 2021 14:44:19 +0000
Message-ID: <100655.c772561690@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-772561690
X-GitHub-Login: LuigiPiucco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `libvulkan.so.1`, it was missing from lib32. About video acceleration, I added VDPAU and and VA-API to Steam's bwrap, but pressure-vessel doesn't seem to be picking them up. Where does it look for them, and would setting their variables to the default non-prefixed path help? They're unset right now. Also, there's some weird behavior with 32 bit DRI drivers: capsule-capture-libs says it captured them, but they aren't in the overrides folder. 64 bit are there in the proper folder.
