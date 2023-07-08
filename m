From: "ralph-amissah" <ralph-amissah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dub: 1.30.0 -> 1.32.1
Date: Sat, 08 Jul 2023 18:36:18 +0000
Message-ID: <226813.c1627455194@nixpkgs.nixlore.dev>
In-Reply-To: <226813@nixpkgs.nixlore.dev>
References: <226813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226813#issuecomment-1627455194
X-GitHub-Login: ralph-amissah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

please remove the hold on dub, all checks are passed, and now my reservation also is moot, see below
(it is also trivially possible to update to the current version of dub 1.33.1 it and passes almost all of the tests (that were previously removed, actually they could be put back for this version 1.32.1 as well)

updated
https://forum.dlang.org/thread/mailman.10145.1685112949.31357.digitalmars-d@puremagic.com
copy and paste:

mea culpa (I have had another look)

Yes there was a change in the behavior of dub between v1.30.0 and v1.31.0 onward which (on NixOS) resulted in a build problem with attempting to write to a non-writable /homeless-shelter directory (on NixOS, possibly using nix generally I have not checked).

However, the change does not really matter as there is a simple solution within nix which is in the buildPhase to make sure that the directory HOME exists and/or is set to a writable directory.

export HOME=$(pwd)

which I just found here:
- https://github.com/NixOS/nix/issues/670

(It is not for want of having searched for the like (and not found such) earlier though).

I would not bother further digging into this matter of what changed within dub, at least on NixOS it does not seem to matter provided you know what to do if caught by it.

On the positive side I can confirm that all versions of dub including latest dub 1.33.1, build in nix and pass almost all tests (several were removed to make dub work with earlier nixpkg builds).
