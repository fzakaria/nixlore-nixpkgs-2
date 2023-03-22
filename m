From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Wed, 22 Mar 2023 19:27:04 +0000
Message-ID: <217428.rc1145306174@nixpkgs.nixlore.dev>
In-Reply-To: <217428.r1353340651@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.r1353340651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1145306174
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -381,7 +381,16 @@ else let
> [...]
>          in
> -          explicitFlags ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) crossFlags;
> +          explicitFlags
> +          ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) crossFlags
> +          ++ lib.optionals (stdenv.isEmscripten && stdenv ? cc.cc) [
> +
> +             # TODO ATN: I'm not sure where to put this, it doesn't look like it belongs here
> +            "-DCMAKE_TOOLCHAIN_FILE=${stdenv.cc.cc}/share/emscripten/cmake/Modules/Platform/Emscripten.cmake"

Does a "native" Emscripten build make sense (running Nix on Emscripten)?  If not, put this in crossFlags above, where it'll be at home next to the Darwin one.
