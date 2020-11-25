From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: remove aarch64 as blocker, fixes #104550
Date: Wed, 25 Nov 2020 08:13:34 +0000
Message-ID: <104679.c733541490@nixpkgs.nixlore.dev>
In-Reply-To: <104679@nixpkgs.nixlore.dev>
References: <104679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104679#issuecomment-733541490
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/top-level/release.nix` is for `nixpkgs-unstable` channel, not `nixos-unstable`, so the lagging doesn't seem that urgent (to me at least).  As for `nixos-unstable` itself, it doesn't seem lagging that much so far, thanks to only containing few aarch64 jobs (and to having elevated builder shares).

_For `nixos-unstable` I usually observe lag (between_ commit _date and current date) about half a week; it seems rare to get around a full week._

Personally I think `nixpkgs-unstable` is a weird mix with limited use &ndash; perhaps we should instead have `nixpkgs-unstable-darwin` alike to `nixpkgs-NN.NN-darwin`.  (I mean _channel_ here; having a jobset over all platforms is still quite useful, e.g. for estimating mass rebuild regressions in branches like `staging`.)

Given that aarch64 is lagging that much behind, perhaps users would appreciate separate -aarch64 channels, but we don't have any of those yet... and of course, getting more aarch64 builders would be a nicer solution.
