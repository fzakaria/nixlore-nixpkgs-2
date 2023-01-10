From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Tue, 10 Jan 2023 16:50:47 +0000
Message-ID: <209941.rc1066028045@nixpkgs.nixlore.dev>
In-Reply-To: <209941.rc1065633199@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.rc1065633199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1066028045
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mlt/qt-5.nix b/pkgs/development/libraries/mlt/qt-5.nix
> @@ -33,7 +35,8 @@ mkDerivation rec {
>      owner = "mltframework";
>      repo = "mlt";
>      rev = "v${version}";
> -    sha256 = "sha256-Y7lbfwA0lkQB3PjYQIQaQ0BeXGcgyCmMnDqqZJ8zUaA=";
> +    sha256 = "sha256-rio8HpSa3CpyyrrbaaEmHzM+xJgCl1CCAlVs/9IXq9U=";
> +    fetchSubmodules = true; # For now only contains glaxnimate… not sure how/if it's possible to use directly the packaged glaxnimate.

You mean the final derivation? If yes, no because glaxnimate's output derivation is just a binary + some share files (icons, plugins, python scripts…), while here it tries to use internal functionality of glaxnimate that are not exposed as libraries.
