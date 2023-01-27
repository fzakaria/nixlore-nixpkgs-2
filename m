From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] kodi: 19.4 -> 20.0
Date: Fri, 27 Jan 2023 07:13:16 +0000
Message-ID: <201835.rc1088645257@nixpkgs.nixlore.dev>
In-Reply-To: <201835.rc1086911070@nixpkgs.nixlore.dev>
References: <201835@nixpkgs.nixlore.dev> <201835.rc1086911070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201835#discussion_r1088645257
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix b/pkgs/applications/video/kodi/addons/inputstream-adaptive/default.nix
> @@ -1,16 +1,29 @@
>  { stdenv, lib, rel, addonDir, buildKodiBinaryAddon, fetchFromGitHub, expat, glib, nspr, nss, gtest }:
> +let
> +  bento4 = fetchFromGitHub {

The proper fix (and I'm playing fast and loose with "proper" here) is to override `src` on the nixpkgs `bento4` package and build that normally - then have the plugin build with an external bento4 and pass it the custom one. This allows us to cache the bento4 package and benefit for what custom logic we currently have in nixpkgs's bento4.
