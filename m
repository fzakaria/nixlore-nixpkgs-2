From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dealii: init at 9.4.0
Date: Sat, 30 Jul 2022 17:55:26 +0000
Message-ID: <181948.rc933862898@nixpkgs.nixlore.dev>
In-Reply-To: <181948.rc933809188@nixpkgs.nixlore.dev>
References: <181948@nixpkgs.nixlore.dev> <181948.rc933809188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181948#discussion_r933862898
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/dealii/default.nix b/pkgs/development/libraries/science/math/dealii/default.nix
> @@ -0,0 +1,183 @@
> +{ lib
> +, stdenv
> +, fetchzip
> +, symlinkJoin
> +, withDebug ? false
> +, commonCxxFlags ? ""
> +, debugCxxFlags ? ""

This library usually powers quite CPU-intensive software, so I may reasonably expect users to override flags with something like `-march=znver3`. A generic build wouldn't e.g. enable AVX, which can be used by the library and gives a noticeable performance boost.
