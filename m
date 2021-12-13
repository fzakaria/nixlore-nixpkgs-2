From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch glibc to look in /etc/zoneinfo in addition to the configured TZDIR
Date: Mon, 13 Dec 2021 23:39:30 +0000
Message-ID: <141398.rc768206335@nixpkgs.nixlore.dev>
In-Reply-To: <141398.rc768202521@nixpkgs.nixlore.dev>
References: <141398@nixpkgs.nixlore.dev> <141398.rc768202521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141398#discussion_r768206335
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

I don't even understand how this fixes the problem, since `TZDEFAULT` points to `/etc/localtime` and this file exists on my system when the bug occurs.
