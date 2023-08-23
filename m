From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.3.4 -> 1.4.5
Date: Wed, 23 Aug 2023 07:35:41 +0000
Message-ID: <250418.rc1302606378@nixpkgs.nixlore.dev>
In-Reply-To: <250418.patch.cc8283b5c4d5@nixpkgs.nixlore.dev>
References: <250418@nixpkgs.nixlore.dev> <250418.patch.cc8283b5c4d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250418#discussion_r1302606378
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vencord/replace-git.patch b/pkgs/misc/vencord/replace-git.patch
> @@ -1,17 +1,17 @@
> [...]
> -index 7ff599a..85b3bfa 100644
> +index b63ea61..10e4ee1 100644
>  --- a/scripts/build/common.mjs
>  +++ b/scripts/build/common.mjs
> -@@ -24,7 +24,7 @@ import { promisify } from "util";
> - 
> +@@ -33,7 +33,7 @@ export const VERSION = PackageJSON.version;
> + export const BUILD_TIMESTAMP = Date.now();

Correct me if I'm wrong, but if this runs at build time, it doesn't seem [reproducible](https://reproducible-builds.org/)?

Could you use [ `SOURCE_DATE_EPOCH`](https://reproducible-builds.org/docs/source-date-epoch/) from the environment instead? I think it's what you want. (And that sounds like a patch you could send upstream too - `SOURCE_DATE_EPOCH` with `Date.now()` as fallback when not set.)
