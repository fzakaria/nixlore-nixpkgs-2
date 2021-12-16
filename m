From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Thu, 16 Dec 2021 10:18:42 +0000
Message-ID: <141398.rc770402344@nixpkgs.nixlore.dev>
In-Reply-To: <141398.patch.acf339685748@nixpkgs.nixlore.dev>
References: <141398@nixpkgs.nixlore.dev> <141398.patch.acf339685748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398#discussion_r770402344
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/check-etc-zoneinfo.patch b/pkgs/development/libraries/glibc/check-etc-zoneinfo.patch
> @@ -0,0 +1,30 @@
> [...]
> + 	tzdir = default_tzdir;
> +       if (__asprintf (&new, "%s/%s", tzdir, file) == -1)
> + 	goto ret_free_transitions;
> ++
> ++      // nixos specific adjustment - also check /etc/zoneinfo, but only when tzdir
> ++      // equals TZDIR (the default). In all other cases the user has asked
> ++      // for some other path and we can't default to /etc/zoneinfo.
> ++      if (memcmp (tzdir, TZDIR, sizeof TZDIR) == 0) {

I'm not sure about that `sizeof TZDIR`… what happens when TZDIR is longer than tzdir? Wouldn't it just read random memory and possibly cause a segfault?
