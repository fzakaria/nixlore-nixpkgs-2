From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentoonz: 1.4.0 -> 1.5.0
Date: Thu, 23 Dec 2021 23:22:45 +0000
Message-ID: <151500.rc774809608@nixpkgs.nixlore.dev>
In-Reply-To: <151500.rc773490373@nixpkgs.nixlore.dev>
References: <151500@nixpkgs.nixlore.dev> <151500.rc773490373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151500#discussion_r774809608
X-GitHub-Login: chkno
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

Thanks!  I added a `knownVulnerabilities`.
