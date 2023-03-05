From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata-go-d-plugin: 0.50.0 -> 0.51.2 + expose
Date: Sun, 05 Mar 2023 20:37:41 +0000
Message-ID: <218980.rc1125730626@nixpkgs.nixlore.dev>
In-Reply-To: <218980.patch.ea0ab0b07c48@nixpkgs.nixlore.dev>
References: <218980@nixpkgs.nixlore.dev> <218980.patch.ea0ab0b07c48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218980#discussion_r1125730626
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -65,13 +65,14 @@ in stdenv.mkDerivation rec {
> [...]
> +  donStrip = withDebug;
>    env.NIX_CFLAGS_COMPILE = lib.optionalString withDebug "-O1 -ggdb -DNETDATA_INTERNAL_CHECKS=1";
>  
>    postInstall = ''
> -    ln -s ${go-d-plugin}/lib/netdata/conf.d/* $out/lib/netdata/conf.d
> -    ln -s ${go-d-plugin}/bin/godplugin $out/libexec/netdata/plugins.d/go.d.plugin
> +    ln -s ${netdata-go-d-plugin}/lib/netdata/conf.d/* $out/lib/netdata/conf.d
> +    ln -s ${netdata-go-d-plugin}/bin/godplugin $out/libexec/netdata/plugins.d/go.d.plugin

Sorry I forgot to mention to also rename it to `netdata-go-plugins` here. https://github.com/NixOS/nixpkgs/pull/219741
