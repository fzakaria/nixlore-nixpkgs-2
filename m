From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.darling: fix build on case-insensitive filesystems
Date: Wed, 27 Jan 2021 15:21:25 +0000
Message-ID: <110685.c768358833@nixpkgs.nixlore.dev>
In-Reply-To: <110685@nixpkgs.nixlore.dev>
References: <110685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110685#issuecomment-768358833
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks stdenv https://gist.github.com/veprbl/f94b093aeaaaf879506432add0422f62

It's because the new `os/availability.h` updated here conflicted with the old `Availability.h` in `xnu`. Now we have 3 options:
1. You directly review #110840, which contains both new `daring` and new `xnu`, it could build Libsystem from bootstrap. This PR wouldn't be needed anymore.
2. I cp the new `Availability.h` from `daring` temporarily (it contains anyway), get this PR merged, and replace it when #110840 merged.
3. I drop the new `os/availability.h` here, get this PR merged, and update it on #110840 's commit.

@veprbl which one do you prefer?
