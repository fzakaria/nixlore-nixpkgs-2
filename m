From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arb: 2.17.0 -> 2.18.0
Date: Wed, 20 Jan 2021 18:51:37 +0000
Message-ID: <90466.c763858205@nixpkgs.nixlore.dev>
In-Reply-To: <90466@nixpkgs.nixlore.dev>
References: <90466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90466#issuecomment-763858205
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/pull/109890

The way I have always kept it is to
1. update sage dependencies when upstream support is available, backporting patches to sage if necessary.
2. keep a WIP PR in which I track the intermediate sage releases.

The reason for (1) is that it simplifies the actual update (ideally we only need to update the sage source and remove most of the patches) and does not block the dependencies. The downside is that `sage` in nixpkgs might deviate slightly from upstream sage, which could introduce bugs or be confusing for a user.

The reason for (2) is again that it simplifies the update process. Instead of having to fix all the breakage that the update introduces at once, the work can be split over a longer time and multiple commits. Nix specific regressions can be reported/fixed during the beta phase. By the time the new release is official, the update is already almost finished. Having intermediate commits for the beta releases can also help when trying to pin down regressions with `git-bisect`.

That's just my process though. It has its upsides and its downsides. If you want to tackle the next update, whatever works best for you is good :)
