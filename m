From: "SpriteOvO" <SpriteOvO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract: install with bundle binaries
Date: Mon, 07 Aug 2023 09:39:01 +0000
Message-ID: <247542.rc1285627974@nixpkgs.nixlore.dev>
In-Reply-To: <247542.rc1285292737@nixpkgs.nixlore.dev>
References: <247542@nixpkgs.nixlore.dev> <247542.rc1285292737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247542#discussion_r1285627974
X-GitHub-Login: SpriteOvO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/java/jextract/default.nix b/pkgs/development/tools/java/jextract/default.nix
> @@ -87,6 +92,7 @@ stdenv.mkDerivation {
>      makeWrapper "${jdk20}/bin/java" "$out/bin/jextract" \
>        --add-flags "--enable-preview" \
>        --add-flags "--class-path $out/share/java/org.openjdk.jextract-unspecified.jar" \
> +      --add-flags "-Djava.library.path=${llvmPackages.libclang.lib}/lib" \

Since we don't specify `-Djava.library.path` anymore, I think it's no need to link to that issue now.
