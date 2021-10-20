From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Wed, 20 Oct 2021 20:10:07 +0000
Message-ID: <141398.rc733110065@nixpkgs.nixlore.dev>
In-Reply-To: <141398.patch.acf339685748@nixpkgs.nixlore.dev>
References: <141398@nixpkgs.nixlore.dev> <141398.patch.acf339685748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398#discussion_r733110065
X-GitHub-Login: Mic92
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

One way to avoid the extra stat64 is to just skip the next stat64 a few lines below and add another stat64 in the else branch. I wonder if we should be conservative here and and only fallback to `/etc/zoneinfo` if stat64 returns `-ENOENT` instead of masking other errors in example `-EPERM`. To be even more conservative this code could check if we run in the `tzdir = default_tzdir (== "/usr/share/zoneinfo")` case and only fallback in this case instead if TZDIR is set to some value.
