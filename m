From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HentaiAtHome: use default JDK with ZGC support
Date: Fri, 17 Jun 2022 18:11:04 +0000
Message-ID: <178019.rc900405359@nixpkgs.nixlore.dev>
In-Reply-To: <178019.patch.0ada41cd5266@nixpkgs.nixlore.dev>
References: <178019@nixpkgs.nixlore.dev> <178019.patch.0ada41cd5266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178019#discussion_r900405359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/HentaiAtHome/default.nix b/pkgs/applications/misc/HentaiAtHome/default.nix
> @@ -1,24 +1,43 @@
> [...]
> +
> +  LANG = "en_US.UTF-8";
> +  LOCALE_ARCHIVE = lib.optionalString (buildPlatform.libc == "glibc")
> +    "${buildPackages.glibcLocales}/lib/locale/locale-archive";
> +
> +  buildPhase = ''
> +    make all
> +  '';

We should use the default buildPhase and add makeFlags. Otherwise we miss things like -j$NIX_BUILD_CORES.
