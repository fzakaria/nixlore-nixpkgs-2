From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Sun, 12 Dec 2021 21:37:06 +0000
Message-ID: <141398.rc767331223@nixpkgs.nixlore.dev>
In-Reply-To: <141398.rc733110065@nixpkgs.nixlore.dev>
References: <141398@nixpkgs.nixlore.dev> <141398.rc733110065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398#discussion_r767331223
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/check-etc-zoneinfo.patch b/pkgs/development/libraries/glibc/check-etc-zoneinfo.patch
> @@ -0,0 +1,24 @@
> [...]
> + 	goto ret_free_transitions;
> +-      file = new;
> ++
> ++      // nixos specific adjustment - also check /etc/zoneinfo. Does an extra syscall
> ++      // to __stat64 which is not amazing. Not sure how else to solve. Might be worth
> ++      // checking "/etc/zoneinfo/" first in case most people use this on nixos itself.
> ++      struct stat64 st;
> ++      if (__stat64 (new, &st) == 0) {

I spent a little bit more time thinking about this. I think my current logic is broken because it always defaults to `/etc/zoneinfo`, even if `TZDIR` points to somewhere that would have failed with `ENOENT`. I changed the logic to only check `/etc/zoneinfo` if `TZDIR` is is `TZDEFAULT`.

I also don't think we can drop the `__stat64` further down because there are several other paths through the code that rely on it. And now that I've changed the check to `ENOENT` the newly added `__stat64` would not even be checking the same error condiions.
