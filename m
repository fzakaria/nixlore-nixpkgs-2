From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: support static compilation
Date: Sun, 23 Aug 2020 21:54:10 +0000
Message-ID: <96014.rc475271790@nixpkgs.nixlore.dev>
In-Reply-To: <96014.patch.bb9c1e548319@nixpkgs.nixlore.dev>
References: <96014@nixpkgs.nixlore.dev> <96014.patch.bb9c1e548319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96014#discussion_r475271790
X-GitHub-Login: 7c6f434c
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

Does this mean there was a memory leak upstream? Not sure I like this being silently in the middle of allow-static-build patch…
