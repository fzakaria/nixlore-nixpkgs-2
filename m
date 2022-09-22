From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.3.3 -> 15.4.0
Date: Thu, 22 Sep 2022 14:19:22 +0000
Message-ID: <192423.rc977719199@nixpkgs.nixlore.dev>
In-Reply-To: <192423.patch.4e1ac07bd937@nixpkgs.nixlore.dev>
References: <192423@nixpkgs.nixlore.dev> <192423.patch.4e1ac07bd937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192423#discussion_r977719199
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/update-pg.patch b/pkgs/applications/version-management/gitlab/update-pg.patch
> @@ -1,13 +1,13 @@
> [...]
> +@@ -1019,7 +1019,7 @@ GEM
>         tty-color (~> 0.5)
>       peek (1.1.0)
>         railties (>= 4.0.0)
>  -    pg (1.4.1)
>  +    pg (1.4.3)
> -     pg_query (2.1.3)
> +     pg_query (2.1.4)

Did this fail to cleanly apply because of this line (`pg_query`)? Seems weird since it only touches the `pg` line, which hasn't changed, but just making sure. (I ask this since I don't see the point in updating the patch if it still cleanly applies as expected, which I'd expect it to since the problematic line is still the same, and nothing else other than the surrounding lines changed, which should still apply cleanly.)

I really should just open an issue or an MR for this to get it fixed in the next release, who knows if it'll get lost in their sea of issues/MRs, though.
