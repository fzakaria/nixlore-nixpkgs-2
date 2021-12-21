From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentoonz: 1.4.0 -> 1.5.0
Date: Tue, 21 Dec 2021 22:51:59 +0000
Message-ID: <151500.rc773490373@nixpkgs.nixlore.dev>
In-Reply-To: <151500.patch.920c5cd2b499@nixpkgs.nixlore.dev>
References: <151500@nixpkgs.nixlore.dev> <151500.patch.920c5cd2b499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151500#discussion_r773490373
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/opentoonz/libtiff.nix b/pkgs/applications/graphics/opentoonz/libtiff.nix
> @@ -2,20 +2,38 @@
> [...]
> -#     this modified libtiff as well.
> +#  2. To avoid a diamond-dependency problem with opencv linking the normal libtiff
> +#     and opentoonz linking opencv and this modified libtiff, we build an opencv
> +#     against this modified libtiff as well.
> +#
> +# We use a separate mkDerivation rather than a minimal libtiff.overrideAttrs
> +# because the main libtiff builds with cmake and this version of libtiff was
> +# forked before libtiff gained CMake build capability (added in libtiff-4.0.5).

~I'd like to see it include upstream's `patches` if possible. Even though we don't have any security patches in there right now, when they get added I'd like to be sure we're not leaving this variant unpatched.~ ain't gonna apply to a libtiff from 2012
