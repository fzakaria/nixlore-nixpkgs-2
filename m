From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: add wrapper
Date: Mon, 07 Nov 2022 19:05:52 +0000
Message-ID: <196885.rc1015796795@nixpkgs.nixlore.dev>
In-Reply-To: <196885.rc1009862081@nixpkgs.nixlore.dev>
References: <196885@nixpkgs.nixlore.dev> <196885.rc1009862081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196885#discussion_r1015796795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
> @@ -18,73 +18,91 @@ let
> [...]
>      runHook preInstall
>  
> -    cp -R webapp $out
> -    cp ${jitsi-meet}/libs/external_api.min.js $out/jitsi_external_api.min.js
> -    echo "${version}" > "$out/version"
> -    jq -s '.[0] * .[1]' "config.sample.json" "${configOverrides}" > "$out/config.json"
> +    mkdir -p $out
> +    ln -s ${unwrapped}/* $out

If you want to recursively create a symlink tree then lndir is nice. If we would modify files deeper down then we definitely would want to use it but here it is probably irrelevant.
