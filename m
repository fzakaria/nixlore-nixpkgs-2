From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] kodi: 19.4 -> 20.0
Date: Fri, 27 Jan 2023 12:19:03 +0000
Message-ID: <201835.rc1088899912@nixpkgs.nixlore.dev>
In-Reply-To: <201835.rc1086911070@nixpkgs.nixlore.dev>
References: <201835@nixpkgs.nixlore.dev> <201835.rc1086911070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201835#discussion_r1088899912
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix b/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
> @@ -1,16 +1,29 @@
>  { stdenv, lib, rel, addonDir, buildKodiBinaryAddon, fetchFromGitHub, expat, glib, nspr, nss, gtest }:
> +let
> +  bento4 = fetchFromGitHub {

> * our `bento4` doesn't resemble what upstream distributes so this isn't currently an option, though i did some work on that and could fix it ...if i find motivation to do so

I guess I need to emphasize this more. Our `bento4` package looks **nothing** like what upstream (or `kodi`l provides. The entire directory structure is different and there are almost no overlapping files. The way we build `bento4` is almost completely incompatible (wrong?). There is nothing of value in our `bento4` package for `kodi`.

If course of I go ahead and "fix" our `bento4` then what you said is entirely accurate, which is why you said it 👍

I'll try to find some motivation to finish my `bento4` work (very close) and then make a PR... at some point.

On that note I would also like to clean up how we build all these `kodi` vendored packages and do the same for the rest of the dependencies we don't do this for yet.

Let's leave this comment unresolved as an indicator I'll come back to this at some point in the future after this PR is merged.
