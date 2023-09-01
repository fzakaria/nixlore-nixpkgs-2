From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Fri, 01 Sep 2023 15:05:17 +0000
Message-ID: <250435.rc1313158667@nixpkgs.nixlore.dev>
In-Reply-To: <250435.rc1312951226@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev> <250435.rc1312951226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#discussion_r1313158667
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openroad/default.nix b/pkgs/applications/science/electronics/openroad/default.nix
> @@ -79,7 +80,12 @@ mkDerivation rec {
> [...]
> -    ./0001-Fix-string-formatting-in-tests.patch
> +    (fetchpatch {
> +      name = "openroad-fix-fmt-10.patch";
> +      url = "https://github.com/The-OpenROAD-Project/OpenROAD/commit/9396f07f28e0260cd64acfc51909f6566b70e682.patch";
> +      hash = "sha256-jy8K8pdhSswVz6V6otk8JAI7nndaFVMuKQ/4A3Kzwns=";
> +    })
> +    ./0001-Disable-failing-regression-tests.patch
>      ./0002-Ignore-warning-on-stderr.patch

No, but I can't really work on openROAD right now because or-tools is broken...
