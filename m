From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [DRAFT] monica: init at 3.7.0 & nixos-module
Date: Wed, 05 Oct 2022 12:54:58 +0000
Message-ID: <162775.rc987888773@nixpkgs.nixlore.dev>
In-Reply-To: <162775.patch.aff87ca03e76@nixpkgs.nixlore.dev>
References: <162775@nixpkgs.nixlore.dev> <162775.patch.aff87ca03e76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162775#discussion_r987888773
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/monica/default.nix b/pkgs/servers/web-apps/monica/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir $out
> +    cp -R * $out/
> +    rm -rf $out/storage
> +    ln -s ${dataDir}/.env $out/.env
> +    ln -s ${dataDir}/storage $out/storage

Unless I am mistaken, this will fail due to the build sandbox no?
