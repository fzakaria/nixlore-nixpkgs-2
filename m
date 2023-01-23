From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armTrustedFirmware: Fix bintools 2.39 regression (LOAD segment with RWX)
Date: Mon, 23 Jan 2023 15:00:35 +0000
Message-ID: <195275.c1400492880@nixpkgs.nixlore.dev>
In-Reply-To: <195275@nixpkgs.nixlore.dev>
References: <195275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195275#issuecomment-1400492880
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @samueldr,
Thanks for documenting this so nicely with the error message right next to the fix! I was updating nixpkgs on a different build of ATF, and quickly finding this probably saved me quite some time.

What I am curious about is that you put the flag down with a single `-`.
I am _also_ building this against an older version of `nixpkgs` (with apparently binutils 2.38) and that was complaining:
```
/nix/store/vwsfkvn1zp4z0gznxx2r478v0rrwncpk-binutils-2.38/bin/ld.bfd: Error: unable to disambiguate: -no-warn-rwx--segments (did you mean --no-warn-rwx-segments ?)
```

Searching for "no-warn-rwx-segments" I could also find no mention of the flag with a single minus, `--` seems the way to go (see e.g. `info ld` > Invocation > Options).

*[With french accent]* Many hours later:
Turns out binutils was just making a guess above. v2.38 does not know `no-warn-rwx-segments` either way. Guess either one works in v2.39+.

Using two minuses (`--`) still seems more correct.
