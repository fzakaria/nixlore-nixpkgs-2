From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Mon, 27 Mar 2023 08:09:45 +0000
Message-ID: <209941.rc1148940712@nixpkgs.nixlore.dev>
In-Reply-To: <209941.rc1065633199@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev> <209941.rc1065633199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#discussion_r1148940712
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

I have to admit that I don't see much advantage of using `glaxnimate.src` as an upgrade to glaxnimate could easily break the current package, for instance if glaxnimate removes or rename the C functions used in this plugin… (which will certainly arrive as they plan to refactor the code of the library) And I don't see much advantage over fetching the module, am I missing something?
