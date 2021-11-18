From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powertop: pull upstream fix for ncurses-6.3
Date: Thu, 18 Nov 2021 23:33:30 +0000
Message-ID: <146553.c973445697@nixpkgs.nixlore.dev>
In-Reply-To: <146553@nixpkgs.nixlore.dev>
References: <146553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146553#issuecomment-973445697
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, patch just adds `"%s",` in a few places, presumably in response to ncurses adding appropriate bits to their headers so that compilers warn on these like other format string operations.

Anyway it's an upstream patch, straightforward, change here looks done per our ways :).

---

(please let's not hold this back for this, but for lack of better place to put it: looking through their commit history, maybe we want to grab https://github.com/fenrus75/powertop/commit/33a23e7517c1b2e4e6729feb9bf90fd937d797ce as well until next release? Fixes a buffer overrun on long cmdline's which nix-land makes worse but likely aren't hitting 4096 very often...shrug)
