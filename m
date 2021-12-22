From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentoonz: 1.4.0 -> 1.5.0
Date: Wed, 22 Dec 2021 05:41:18 +0000
Message-ID: <151500.rc773613408@nixpkgs.nixlore.dev>
In-Reply-To: <151500.rc773490373@nixpkgs.nixlore.dev>
References: <151500@nixpkgs.nixlore.dev> <151500.rc773490373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151500#discussion_r773613408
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

Yup.  `vulnix $(nix-build . -A opentoonz-libtiff)` counts 35.  [An NVD search](https://nvd.nist.gov/vuln/search/results?form_type=Advanced&results_type=overview&isCpeNameSearch=true&seach_type=all&query=cpe:2.3:a:libtiff:libtiff:4.0.3:*:*:*:*:*:*:*) counts 50.  I opened https://github.com/opentoonz/opentoonz/issues/4193 about it.
