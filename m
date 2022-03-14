From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] klavaro: 3.11 -> 3.13, espeak support
Date: Mon, 14 Mar 2022 03:57:36 +0000
Message-ID: <129707.c1066313946@nixpkgs.nixlore.dev>
In-Reply-To: <129707@nixpkgs.nixlore.dev>
References: <129707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129707#issuecomment-1066313946
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed that 2 icons are missing:

I've created a patch that fixes up a bunch of icon names, fixes missing icons for me.  Only the second icon was missing for me, if it's still missing for you I can check what they're trying to look for and we can investigate.
(my patch was driven by what was missing on my system, FWIW)

> I installed espeak, but don't hear anything. How should it work?

I had trouble with this when putting this together, too.  I think you maybe have to use certain modes and such.  Definitely check the 'Speech' checkmark on the main menu GUI (shown on launch).  It's working for me now on '3. Speed' once you get going it seems to read the next word after each space.

Also, presently this bakes the espeak path into the code, so there's no need to install it separately.  This may be worth revisiting, as mentioned above re:impact on closure and honestly I'm not sure how useful this is even for its intended audience.  But I don't know :).

IIRC if we don't patch it in, it'll attempt to find `espeak` from `PATH`.  If not found the experience isn't great, and I think that's partly what I was trying to address here.

> gtkdatabox update is in nixpkgs since [68daf3d](https://github.com/NixOS/nixpkgs/commit/68daf3df1f64cf91cb823c432e71975b7d006da1)
> 
> But klavaro bump is still relevant

Great, thanks for the follow-up.  I've dropped the redundant gtkdatabox bit and updated the PR.  I think I'll submit these included patches upstream, but haven't done so yet and probably won't get to it tonight.

The invalid free fix was a crashing bug that 1)seemed to bork language detection, sometimes guessing my default should be all manner of things 2)caused crashes (or valgrind issues) especially when starting without `~/.config/klavaro`.  Patch is basically fixing a bug with this method where it only updated its copy of the pointer (string) not the caller's (and also free'd memory the callee still pointed to).
