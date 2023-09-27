From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchpatch2` allows lengths of commit hashes to change
Date: Wed, 27 Sep 2023 15:18:03 +0000
Message-ID: <257446.c1737610535@nixpkgs.nixlore.dev>
In-Reply-To: <257446@nixpkgs.nixlore.dev>
References: <257446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257446#issuecomment-1737610535
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. That may very well be the cause for the change in the original generated patch.

But regardless of _why_, there are arbitrarily shortened commit hashes in the "normalized" output patch, that, as far as I can tell, have no meaning for the application of the patch. _That_ should be fixed.

I am not sure in whose "responsibility" that falls. nixpkgs or patchutils?

---

Or I suppose we could reply on this (https://github.com/orgs/community/discussions/12531#discussioncomment-5271653):

> It seems like there is already an undocumented option: `?full_index=1`

But that we should then ... somehow make sure that  nix users/uses actually use (automatically/documentation/?).
