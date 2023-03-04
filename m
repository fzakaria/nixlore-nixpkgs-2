From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openjdk (staging-next, aarch64-linux)
Date: Sat, 04 Mar 2023 21:04:44 +0000
Message-ID: <219513.c1454875232@nixpkgs.nixlore.dev>
In-Reply-To: <219513@nixpkgs.nixlore.dev>
References: <219513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219513#issuecomment-1454875232
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! Looking. Probably an environment preservation behaviour change in `4.4 -> 4.4.1`. One of these two:
```
* WARNING: Backward-incompatibility!
  In previous releases it was not well-defined when updates to MAKEFLAGS made
  inside a makefile would be visible.  This release ensures they are visible
  immediately, even when invoking $(shell ...) functions.  Also, command line
  variable assignments are now always present in MAKEFLAGS, even when parsing
  makefiles.
  Implementation provided by Dmitry Goncharov <dgoncharov@users.sf.net>

* Previously target-specific variables would inherit their "export" capability
  from parent target-specific variables even if they were marked private.  Now
  private parent target-specific variables have no affect.  For more details
  see https://savannah.gnu.org/bugs/index.php?61463
```
I'll spend a few minutes reproducing and will likely reintroduce `gnumake-4.4` just for openjdk to workaround (unless opekjdk already fixed it).
