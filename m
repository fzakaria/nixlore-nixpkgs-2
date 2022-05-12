From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidsvn: fix the build
Date: Thu, 12 May 2022 10:03:23 +0000
Message-ID: <172540.rc871196651@nixpkgs.nixlore.dev>
In-Reply-To: <172540.patch.05f976210a24@nixpkgs.nixlore.dev>
References: <172540@nixpkgs.nixlore.dev> <172540.patch.05f976210a24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172540#discussion_r871196651
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/rapidsvn/default.nix b/pkgs/applications/version-management/rapidsvn/default.nix
> @@ -9,19 +9,36 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/RapidSVN/RapidSVN/pull/44/commits/92927af764f92b3731333ed3dba637f98611167a.patch";
> +      hash = "sha256-4PdShGcfFwxjdI3ygbnKFAa8l9dGERq/xSl54WisgKM=";
> +    })
> +    (fetchpatch {
> +      url = "https://github.com/RapidSVN/RapidSVN/pull/44/commits/3e375f11d94cb8faddb8b7417354a9fb51f304ec.patch";
> +      hash = "sha256-BUpCMEH7jctOLtJktDUE52bxexfLemLItZ0IgdAnq9g=";
> +    })

Sorry for asking this, but could we maybe bump this package to build from `master` instead? This 0.12.1 release is ancient (from 2012!) and all those patches were merged. It also seems that the `master` includes some fixes that may make this package works with newer versions of C++ (so maybe the `NIX_CFLAGS_COMPILE` will become unnecessary).
