From: "ADKaster" <ADKaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybird: init at unstable-2022-07-20
Date: Mon, 25 Jul 2022 18:46:12 +0000
Message-ID: <182432.rc929191805@nixpkgs.nixlore.dev>
In-Reply-To: <182432.rc929085626@nixpkgs.nixlore.dev>
References: <182432@nixpkgs.nixlore.dev> <182432.rc929085626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182432#discussion_r929191805
X-GitHub-Login: ADKaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    mkdir -p $out/lib/ladybird
> +    cp -d _deps/lagom-build/*.so* $out/lib/ladybird/
> +    runHook postInstall
> +  '';
> +
> +  # Patch rpaths
> +  preFixup = ''
> +    for f in $out/bin/ladybird $out/lib/ladybird/*.so; do

Made one here https://github.com/awesomekling/ladybird/issues/36
