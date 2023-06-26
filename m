From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Mon, 26 Jun 2023 16:07:35 +0000
Message-ID: <207308.rc1242432465@nixpkgs.nixlore.dev>
In-Reply-To: <207308.patch.7157bd797b11@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.patch.7157bd797b11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1242432465
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -23,104 +23,133 @@ rec {
> [...]
> +                  jar xf $out/lib/gradle/lib/native-platform-linux-${arch}$variant-${nativeVersion}.jar
> +                  patchelf \
> +                    --set-rpath "${stdenv.cc.cc.lib}/lib64:${lib.makeLibraryPath [ stdenv.cc.cc ncurses5 ncurses6 ]}" \
> +                    net/rubygrapefruit/platform/linux-${arch}$variant/libnative-platform*.so
> +                  jar cf native-platform-linux-${arch}$variant-${nativeVersion}.jar .
> +                  mv native-platform-linux-${arch}$variant-${nativeVersion}.jar $out/lib/gradle/lib/
> +                  popd
> +                done

please add some comment/s explaining what you are doing here.
