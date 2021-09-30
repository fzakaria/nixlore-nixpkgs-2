From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pamixer: 1.4 -> unstable-2021-03-29
Date: Thu, 30 Sep 2021 22:08:24 +0000
Message-ID: <139961.rc719800485@nixpkgs.nixlore.dev>
In-Reply-To: <139961.patch.4c2579ed946e@nixpkgs.nixlore.dev>
References: <139961@nixpkgs.nixlore.dev> <139961.patch.4c2579ed946e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139961#discussion_r719800485
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pamixer/default.nix b/pkgs/applications/audio/pamixer/default.nix
> @@ -1,20 +1,30 @@
> -{ lib, stdenv, fetchFromGitHub, fetchpatch, boost, libpulseaudio }:
> +{ lib, stdenv, fetchFromGitHub, fetchpatch, boost, libpulseaudio, installShellFiles }:
>  
>  stdenv.mkDerivation rec {
>    pname = "pamixer";
> -  version = "1.4";
> +  version = "unstable-2021-03-29";

currently having a version starting with unstable messes up `builtins.parseDrvName` and  `nix run`
my recommendation is to either set `meta.mainProgram` (what i would probably do) or use some other style of version, which there is an ongoing discussion about normalization: https://github.com/NixOS/rfcs/pull/107
