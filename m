From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perceptualdiff: set "meta.platforms = platforms.unix"
Date: Wed, 10 Nov 2021 00:24:45 +0000
Message-ID: <144668.rc746151941@nixpkgs.nixlore.dev>
In-Reply-To: <144668.rc746100207@nixpkgs.nixlore.dev>
References: <144668@nixpkgs.nixlore.dev> <144668.rc746100207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144668#discussion_r746151941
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

Still, upstream still has updates. I don't think it is impossible to it eventually support `aarch64-darwin`.

Also, `aarch64-darwin` is not a Tier 1/Tier 2 supported system, so it doesn't matter too much if this doesn't build. And I think it is nice to allow people to build themselves, so they can know what is broken and maybe submit a patch later fixing the system. The way it is now, they can't even try to build to discover if it is really broken or not.
