From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentoonz: 1.4.0 -> 1.5.0
Date: Wed, 22 Dec 2021 21:35:59 +0000
Message-ID: <151500.rc774191246@nixpkgs.nixlore.dev>
In-Reply-To: <151500.rc773490373@nixpkgs.nixlore.dev>
References: <151500@nixpkgs.nixlore.dev> <151500.rc773490373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151500#discussion_r774191246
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

It's "fine" as long as we add a `knownVulnerabilities` listing them, or perhaps rather than a definitive list, general advice "don't open untrusted files with `opentoonz`.
