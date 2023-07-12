From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigHook: init
Date: Wed, 12 Jul 2023 14:53:10 +0000
Message-ID: <242397.rc1261304913@nixpkgs.nixlore.dev>
In-Reply-To: <242397.rc1261189340@nixpkgs.nixlore.dev>
References: <242397@nixpkgs.nixlore.dev> <242397.rc1261189340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242397#discussion_r1261304913
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/setup-hook.sh b/pkgs/development/compilers/zig/setup-hook.sh
> @@ -0,0 +1,74 @@
> [...]
> +    zig build install $zigBuildFlags "${zigBuildFlagsArray[@]}" $zigInstallFlags "${zigInstallFlagsArray[@]}"
> +
> +    runHook postInstall
> +}
> +
> +addEnvHooks "$targetOffset" zigSetGlobalCacheDir
> +
> +if [ -z "${dontUseZigBuild-}" -a -z "${buildPhase-}" ]; then

Other similar codes name their variables the same. Indeed my inspirations (meson, ninja, cmake) use vars like `dontUseMesonConfigure`, `dontUseNinjaCheck`...

It's an unwritten standard I want to keep. Also, I like `longButDescriptiveCamelCaseVariable`s.
