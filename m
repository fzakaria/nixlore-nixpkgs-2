From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speed up application startup by using `ld.so.cache`
Date: Mon, 02 Jan 2023 10:03:05 +0000
Message-ID: <207061.rc1059933488@nixpkgs.nixlore.dev>
In-Reply-To: <207061.patch.27c7c0a90851@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev> <207061.patch.27c7c0a90851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061#discussion_r1059933488
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/dl-cache.patch b/pkgs/development/libraries/glibc/dl-cache.patch
> @@ -0,0 +1,140 @@
> [...]
> ++  static const char *loader_cache;
> ++
> ++  if (loader_cache == NULL)
> ++    {
> ++      static const char store[] = @STORE_DIRECTORY@;
> ++      const char *origin = _dl_get_origin ();
> ++
> ++      /* Check whether ORIGIN is something like "/gnu/store/…-foo/bin".  */

```suggestion
+      /* Check whether ORIGIN is something like "/nix/store/…-foo/bin".  */
```
