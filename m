From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lv2 + sratom + lilv: support cross-compilation
Date: Sun, 10 Apr 2022 15:07:21 +0000
Message-ID: <151811.rc846793464@nixpkgs.nixlore.dev>
In-Reply-To: <151811.rc807497697@nixpkgs.nixlore.dev>
References: <151811@nixpkgs.nixlore.dev> <151811.rc807497697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151811#discussion_r846793464
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lilv/default.nix b/pkgs/development/libraries/audio/lilv/default.nix
> @@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkg-config python3 wafHook ];
>    buildInputs = [ serd sord sratom ];
>    propagatedBuildInputs = [ lv2 ];
> +  dontAddWafCrossFlags = true;
> +
> +  preConfigure = ''
> +    export PKGCONFIG="$PKG_CONFIG"

Thanks again for the suggestion, I applied it and it seems to work well.
