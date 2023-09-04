From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] spdlog: 1.11.0 -> 1.12.0
Date: Mon, 04 Sep 2023 08:24:40 +0000
Message-ID: <250435.rc1314600177@nixpkgs.nixlore.dev>
In-Reply-To: <250435.rc1313812123@nixpkgs.nixlore.dev>
References: <250435@nixpkgs.nixlore.dev> <250435.rc1313812123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250435#discussion_r1314600177
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openroad/default.nix b/pkgs/applications/science/electronics/openroad/default.nix
> @@ -79,7 +80,12 @@ mkDerivation rec {
>    ];
>  
>    patches = [
> -    ./0001-Fix-string-formatting-in-tests.patch
> +    (fetchpatch {
> +      name = "openroad-fix-fmt-10.patch";
> +      url = "https://github.com/The-OpenROAD-Project/OpenROAD/commit/9396f07f28e0260cd64acfc51909f6566b70e682.patch";

Added a link now. The patch works but the maintainers would like a different approach.
I would like to work on that independently of this PR.
