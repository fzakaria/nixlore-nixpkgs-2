From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 01:05:34 +0000
Message-ID: <235024.rc1266058148@nixpkgs.nixlore.dev>
In-Reply-To: <235024.patch.40f8d8b2569f@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.patch.40f8d8b2569f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266058148
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jsoncpp/default.nix b/pkgs/development/libraries/jsoncpp/default.nix
> @@ -40,17 +40,18 @@ stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optional ((stdenv.buildPlatform != stdenv.hostPlatform) || secureMemory) "-DJSONCPP_WITH_TESTS=OFF";
> 
>    # this is fixed and no longer necessary in 1.9.5 but there they use
>    # memset_s without switching to a different c++ standard in the cmake files
>    postInstall = lib.optionalString enableStatic ''
> +    cp lib/libjsoncpp.a "$out/lib/libjsoncpp_static.a"
>      (cd $out/lib && ln -sf libjsoncpp_static.a libjsoncpp.a)
>    '';

the comment here seems to indicate that this whole step should no longer be necessary? but I'll defer to maintainers @ttuegel @cpages
