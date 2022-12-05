From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] qemu-vm: remove bootDisk, refactor using make-disk-image with better EFI support
Date: Mon, 05 Dec 2022 01:51:59 +0000
Message-ID: <203641.c1336617600@nixpkgs.nixlore.dev>
In-Reply-To: <203641@nixpkgs.nixlore.dev>
References: <203641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203641#issuecomment-1336617600
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One overall note, still reading this whopper of a PR: I think the lack of separation of concerns by shoving _filesystem creation duties_ with _disk image creation duties_ in the same expression/derivation is likely to cause issues overall. And we're seeing even less separation of concern by addition of irrelevant _machine state_ (EFI vars) within this, I don't really like this.

I agree with you, but this PR has only a small ambition (which took already a lot of time to do "well"), that is, to remove the ad-hoc disk image creation that existed before and put the knobs into that super function (which is bad, I know.)

Once it lands, we can:

- split disk image creation *and* filesystem creation (*with machine state*), to expose a lower level function
- split filesystem creation and generic machine state recording during VM operations

IMHO, it's easier to deal with it in this way also because I have a use case (SecureBoot) which can nourish the adequate refactors, some of them were already mentioned in the N previous PRs (that were closed due to my mistakes), see also https://github.com/NixOS/nixpkgs/pull/187855 which is an interesting symptom exposing ad-hoc knobs to test *images*, but no generic tooling to do this across the ecosystem.
