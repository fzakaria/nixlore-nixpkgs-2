From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] devilutionx: 1.4.1 -> 1.5.0
Date: Thu, 31 Aug 2023 11:43:23 +0000
Message-ID: <238457.c1700882771@nixpkgs.nixlore.dev>
In-Reply-To: <238457@nixpkgs.nixlore.dev>
References: <238457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238457#issuecomment-1700882771
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying to run it too, but had freezes too. However it looks like the freeze happens after a certain amount of time, and not when trying to enter some menu. If I span `Enter` when running the game I can get to the menu to load a singleplayer game, and then it freezes.

> I get this repeated many times followed by a crash:
> 
> ```
> ERROR: Missing font kerning: fonts\24-00.bin
> ERROR: Error
> Failed to open file:
> fonts\grayui.trn
> 
> Couldn't open /nix/store/szmaj1vv8snmlqzks30c1mn0ph1q31wa-devilutionx-1.5.0/bin/assets/fonts/grayui.trn
> ERROR: Error
> Failed to open file:
> ui_art\diablo.pal
> ```
> 
> I thought the `mpq` we build contains these resources... 🤔

https://github.com/diasurgical/devilutionX/blob/master/docs/installing.md

fonts.mpq is a file provided by upstream, and is only required for certain translations. So if you don't have it it's normal to get errors related to fonts.

I've tried to compare the logs from running `devilutionx --verbose` on 1.4.1 and 1.5.0, but they are the same, with just the order of some lines beings changed and differents directories in the nix store being referred, which is normal. So nothing in the logs, and it looks like this is a nix issue ... I'm clueless
