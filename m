From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: add wrapper
Date: Tue, 01 Nov 2022 08:32:03 +0000
Message-ID: <196885.rc1010203473@nixpkgs.nixlore.dev>
In-Reply-To: <196885.rc1009862081@nixpkgs.nixlore.dev>
References: <196885@nixpkgs.nixlore.dev> <196885.rc1009862081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196885#discussion_r1010203473
X-GitHub-Login: linsui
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

What's the benefit? Firefox uses ln directly so I followed it.
