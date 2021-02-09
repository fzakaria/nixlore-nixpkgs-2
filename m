From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] free42: init at 2.5.24a
Date: Tue, 09 Feb 2021 08:10:16 +0000
Message-ID: <112451.rc572670480@nixpkgs.nixlore.dev>
In-Reply-To: <112451.patch.6da9a76256ea@nixpkgs.nixlore.dev>
References: <112451@nixpkgs.nixlore.dev> <112451.patch.6da9a76256ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112451#discussion_r572670480
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/free42/default.nix b/pkgs/applications/misc/free42/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  '';
> +
> +  dontConfigure = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    make -C gtk cleaner
> +    make -C gtk

This is not using -j$NIX_BUILD_CORE.
