From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unscd: init at 0.53
Date: Sun, 23 May 2021 13:56:59 +0000
Message-ID: <124019.rc637550757@nixpkgs.nixlore.dev>
In-Reply-To: <124019.rc637527107@nixpkgs.nixlore.dev>
References: <124019@nixpkgs.nixlore.dev> <124019.rc637527107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124019#discussion_r637550757
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/unscd/default.nix b/pkgs/os-specific/linux/unscd/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +      url = "https://sources.debian.org/data/main/u/${pname}/${version}-1/debian/patches/no_debug_on_invalidate";
> +      sha256 = "0znwzb522zgikb0mm7awzpvvmy0wf5z7l3jgjlkdpgj0scxgz86w";
> +    })
> +    (fetchpatch {
> +      url = "https://sources.debian.org/data/main/u/${pname}/${version}-1/debian/patches/notify_systemd_about_successful_startup";
> +      sha256 = "1ipwmbfwm65yisy74nig9960vxpjx683l3skgxfgssfx1jb9z2mc";
> +    })
> +    ./remove-old-socket.diff

On a deeper look, it's not allowed to create `NSCD_SOCKET_OLD`, right?

Can you add a commit message to the patch (and export via `git format-patch`), so people see what this is about directly?

Also, the general refactoring might be upstreamable - or a version that handles not being able to create `NSCD_SOCKET_OLD` gracefully.

It's always preferrable to push patches upstream, so they eventually end up there, instead of only in nixpkgs. We really should only include them here if upstream rejected it, but it doesn't properly work in nixpkgs.
