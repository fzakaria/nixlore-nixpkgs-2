From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: 1.5.15 -> 1.6.4
Date: Thu, 20 Jan 2022 02:07:21 +0000
Message-ID: <150402.rc788292814@nixpkgs.nixlore.dev>
In-Reply-To: <150402.patch.db8459fed09e@nixpkgs.nixlore.dev>
References: <150402@nixpkgs.nixlore.dev> <150402.patch.db8459fed09e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150402#discussion_r788292814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -44,48 +45,50 @@ let
> [...]
> -    cp buildkit/target/libs/* buildkit/target/linux-libs/* $out/usr/share/cryptomator/libs/
> -
> -    makeWrapper ${jre}/bin/java $out/bin/cryptomator \
> -      --add-flags "-classpath '$out/usr/share/cryptomator/libs/*'" \
> +    mkdir -p $out/bin $out/libs $out/mods
> +    # moving over all libs
> +    cp -r target/mods/* $out/mods
> +    cp target/cryptomator-1.6.4.jar $out/mods

Please use ${version} or a wildcard.
