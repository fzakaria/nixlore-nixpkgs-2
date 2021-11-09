From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: set "meta.platforms = platforms.unix"
Date: Tue, 09 Nov 2021 22:49:11 +0000
Message-ID: <144668.rc746106959@nixpkgs.nixlore.dev>
In-Reply-To: <144668.rc746100207@nixpkgs.nixlore.dev>
References: <144668@nixpkgs.nixlore.dev> <144668.rc746100207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144668#discussion_r746106959
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/perceptualdiff/default.nix b/pkgs/tools/graphics/perceptualdiff/default.nix
> @@ -19,6 +19,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://github.com/myint/perceptualdiff";
>      license = licenses.gpl2Plus;
>      maintainers = with maintainers; [ uri-canva ];
> -    platforms = platforms.x86;
> +    platforms = platforms.x86 ++ ["aarch64-linux"];

It is never supposed to work? Or it doesn't work right now?

Because if the second I think it is better to set `meta.broken = stdenv.hostPlatform.system == "aarch64-darwin"` instead.
