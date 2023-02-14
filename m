From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs 28: flicker present (extra redraws?) on darwin, not on homebrew
Date: Tue, 14 Feb 2023 07:12:40 +0000
Message-ID: <109997.c1429237176@nixpkgs.nixlore.dev>
In-Reply-To: <109997@nixpkgs.nixlore.dev>
References: <109997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109997#issuecomment-1429237176
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > PS: I'm absolutely no Mac build specialist, but afaik MAC_OS_X_VERSION_MAX_ALLOWED is about the latest version of Mac that your source code can target. So you wouldn't break anything before anything, but any mac OS APIs that you rely on that were available after that version won't be available to your program. As I understand it, if you don't care about older macs but instead want to allow your app to use the latest and greatest APIs, you want to play with MAC_OS_X_VERSION_MIN_REQUIRED. [Mac system headers](https://opensource.apple.com/source/CarbonHeaders/CarbonHeaders-8A428/AvailabilityMacros.h.auto.html) have a table explaining this, which gets more confusing the longer I look at it.
> 
> So I've been building my own emacsUnstable (from a current emacs-overlay) with `CFLAGS = "-g -O3 -DMAC_OS_X_VERSION_MAX_ALLOWED=110203"` for the past year or more, and haven't noticed a redraw issue anymore (definitely did before I started using the max_allowed definition). What you mention about max/min versions of the source code used to compile kinda makes sense to me? This is behavior that for most people started with newer versions of macOS (if I recall correctly! - please correct me if that's not the case). So if the drawing routines that emacs uses changed from, say Mavericks to Big Sur, it would make sense that opting into the older behavior via MAX_ALLOWED would restore the (nice) old behavior.
> 
> I think if that is true, the real fix will be to figure out what exactly changed between those releases (and which releases they were!) that emacs's redraws are now causing flickers - and fix that. But in the meantime, I think opting into the older code seems right?

Interesting, I see what you mean: maybe the problem is a new Mac OS API that Emacs is using, when available. And disabling that would prevent flickering.

I rebuilt with your suggested flag, but I still get flickering unfortunately. Maybe we have different root causes?
