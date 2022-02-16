From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lv2 + sratom + lilv: support cross-compilation
Date: Wed, 16 Feb 2022 05:11:23 +0000
Message-ID: <151811.rc807544829@nixpkgs.nixlore.dev>
In-Reply-To: <151811.rc807497697@nixpkgs.nixlore.dev>
References: <151811@nixpkgs.nixlore.dev> <151811.rc807497697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151811#discussion_r807544829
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

Makes sense to me. I'll try that.
