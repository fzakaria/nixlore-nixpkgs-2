From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 14 Aug 2023 11:11:45 +0000
Message-ID: <248547.rc1293330395@nixpkgs.nixlore.dev>
In-Reply-To: <248547.patch.5fe338f4f4bf@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.patch.5fe338f4f4bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1293330395
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/ld-fallback.patch b/pkgs/development/libraries/glibc/ld-fallback.patch
> @@ -0,0 +1,275 @@
> [...]
> ++      %s/env_path_list/fallback_path_list/g
> ++      %s/source/fsource/g
> ++   */
> ++  if (lfp != NULL && *lfp != '\0')
> ++    {
> ++      char *lfp_tmp = strdupa (lfp);
> ++
> ++      /* Decompose the LD_LIBRARY_PATH contents.  First determine how many

```suggestion
+      /* Decompose the LD_FALLBACK_PATH contents.  First determine how many
```
