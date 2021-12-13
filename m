From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Mon, 13 Dec 2021 23:30:56 +0000
Message-ID: <141398.rc768202521@nixpkgs.nixlore.dev>
In-Reply-To: <141398.patch.acf339685748@nixpkgs.nixlore.dev>
References: <141398@nixpkgs.nixlore.dev> <141398.patch.acf339685748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398#discussion_r768202521
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/check-etc-zoneinfo.patch b/pkgs/development/libraries/glibc/check-etc-zoneinfo.patch
> @@ -0,0 +1,36 @@
> [...]
> + 	tzdir = default_tzdir;
> +       if (__asprintf (&new, "%s/%s", tzdir, file) == -1)
> + 	goto ret_free_transitions;
> +-      file = new;
> ++
> ++      // nixos specific adjustment - also check /etc/zoneinfo, but only when new
> ++      // equals TZDEFAULT and TZDEFAULT doesn't exist. In all other cases the
> ++      // user has asked for some other path and we can't default to /etc/zoneinfo.

Why aren't we simply setting the default `TZDIR` value to `/etc/zoneinfo` in [`tzfile.h`](https://github.com/bminor/glibc/blob/595c22ecd8e87a27fd19270ed30fdbae9ad25426/timezone/tzfile.h#L25)?
