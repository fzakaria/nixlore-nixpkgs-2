From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] kodi: 19.4 -> 20.0
Date: Wed, 25 Jan 2023 17:46:15 +0000
Message-ID: <201835.rc1086964444@nixpkgs.nixlore.dev>
In-Reply-To: <201835.rc1086911070@nixpkgs.nixlore.dev>
References: <201835@nixpkgs.nixlore.dev> <201835.rc1086911070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201835#discussion_r1086964444
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix b/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
> @@ -1,16 +1,29 @@
>  { stdenv, lib, rel, addonDir, buildKodiBinaryAddon, fetchFromGitHub, expat, glib, nspr, nss, gtest }:
> +let
> +  bento4 = fetchFromGitHub {

- our `bento4` doesn't resemble what upstream distributes so this isn't currently an option, though i did some work on that and could fix it ...if i find motivation to do so
- even if i were to fix the above point `kodi` is nefarious for vendoring their own modified dependencies for years and years on end - i took a look and what `kodi` has for `bento4` isn't even close to the upstream release :disappointed:
