From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] v2ray: 4.45.0 -> 5.1.0 and refactor
Date: Wed, 21 Sep 2022 06:57:39 +0000
Message-ID: <192196.rc976111906@nixpkgs.nixlore.dev>
In-Reply-To: <192196.patch.4f962f65c429@nixpkgs.nixlore.dev>
References: <192196@nixpkgs.nixlore.dev> <192196.patch.4f962f65c429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192196#discussion_r976111906
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2ray/default.nix b/pkgs/tools/networking/v2ray/default.nix
> @@ -1,69 +1,63 @@
> [...]
> -in runCommand "v2ray-${version}" {
> -  inherit src version;
> -  inherit (core) meta;
> -
> -  nativeBuildInputs = [ makeWrapper ];
> +  postFixup = ''
> +    wrapProgram $out/bin/v2ray \
> +      --set-default V2RAY_LOCATION_ASSET $assetsDrv/share/v2ray

v2ray now searches XDG_DATA_DIRS for assets.
`--suffix XDG_DATA_DIRS $assetsDrv/share`
