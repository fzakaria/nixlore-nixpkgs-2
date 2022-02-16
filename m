From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lv2 + sratom + lilv: support cross-compilation
Date: Wed, 16 Feb 2022 03:09:08 +0000
Message-ID: <151811.rc807497697@nixpkgs.nixlore.dev>
In-Reply-To: <151811.patch.76015b8597fb@nixpkgs.nixlore.dev>
References: <151811@nixpkgs.nixlore.dev> <151811.patch.76015b8597fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151811#discussion_r807497697
X-GitHub-Login: Artturin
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

since waf uses the `PKGCONFIG` variable
https://gitlab.com/ita1024/waf/-/blob/master/waflib/Tools/c_config.py#L213

maybe we should set it in the `wafConfigurePhase` https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/wafHook/setup-hook.sh

something like
```bash
if [ -n "${PKG_CONFIG}" ]; then
  export PKGCONFIG="${PKG_CONFIG}"
fi
