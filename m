From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: implement `LD_FALLBACK_PATH` environment variable
Date: Mon, 14 Aug 2023 11:18:36 +0000
Message-ID: <248547.rc1293335743@nixpkgs.nixlore.dev>
In-Reply-To: <248547.patch.5fe338f4f4bf@nixpkgs.nixlore.dev>
References: <248547@nixpkgs.nixlore.dev> <248547.patch.5fe338f4f4bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248547#discussion_r1293335743
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/ld-fallback.patch b/pkgs/development/libraries/glibc/ld-fallback.patch
> @@ -0,0 +1,275 @@
> [...]
> +   else
> +     __rtld_env_path_list.dirs = (void *) -1;
> ++
> ++  /* Made by copying the above followed by
> ++      %s/llp/lfp/g
> ++      %s/env_path_list/fallback_path_list/g
> ++      %s/source/fsource/g
> ++   */

Instead of duplicating this block, you might be able to insert (approximately) this text:

```
  scan_dl_path(llp, env_path_list, source);
  scan_dl_path(lfp, fallback_path_list, fsource);
}

void
scan_dl_path(char* llp, char** env_path_list, char* source)
{
```

... and get any future changes to the copy-pasted block "for free".
