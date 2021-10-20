From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Wed, 20 Oct 2021 20:12:02 +0000
Message-ID: <141398.rc733111319@nixpkgs.nixlore.dev>
In-Reply-To: <141398.patch.acf339685748@nixpkgs.nixlore.dev>
References: <141398@nixpkgs.nixlore.dev> <141398.patch.acf339685748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398#discussion_r733111319
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/check-etc-zoneinfo.patch b/pkgs/development/libraries/glibc/check-etc-zoneinfo.patch
> @@ -0,0 +1,24 @@
> [...]
> ++
> ++      // nixos specific adjustment - also check /etc/zoneinfo. Does an extra syscall
> ++      // to __stat64 which is not amazing. Not sure how else to solve. Might be worth
> ++      // checking "/etc/zoneinfo/" first in case most people use this on nixos itself.
> ++      struct stat64 st;
> ++      if (__stat64 (new, &st) == 0) {
> ++        file = new;
> ++      } else {

I had something like this in mind:

```suggestion
+      } else if (errno == ENOENT && strcmp (file, TZDEFAULT) == 0) {
```
