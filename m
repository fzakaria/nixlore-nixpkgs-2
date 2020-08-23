From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: support static compilation
Date: Sun, 23 Aug 2020 22:03:59 +0000
Message-ID: <96014.rc475272683@nixpkgs.nixlore.dev>
In-Reply-To: <96014.rc475271790@nixpkgs.nixlore.dev>
References: <96014@nixpkgs.nixlore.dev> <96014.rc475271790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96014#discussion_r475272683
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/no-dynamic.patch b/pkgs/os-specific/linux/lvm2/no-dynamic.patch
> @@ -0,0 +1,267 @@
> [...]
> +                           required if thin_check version is < 0.3.0
> +   --disable-cache_check_needs_check
> +@@ -7842,6 +7858,8 @@ main ()
> +     if (*(data + i) != *(data3 + i))
> +       return 14;
> +   close (fd);
> ++  free (data);
> ++  free (data3);

`configure` (the output from autoconf) is commited in the repository. I ran autoconf, with a slightly more recent version than last maintainer of that file did (more than a year ago).
It looks like it's code that tests features from the environment to detect them, as autoconf usually does. This looks like fixes further upstream in autoconf.

Just like the `runstate` parameter additions, I think they can safely be ignored.
