From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: 0.13.0 -> dev-2023-05
Date: Wed, 14 Jun 2023 21:00:40 +0000
Message-ID: <202665.rc1230165945@nixpkgs.nixlore.dev>
In-Reply-To: <202665.rc1227813189@nixpkgs.nixlore.dev>
References: <202665@nixpkgs.nixlore.dev> <202665.rc1227813189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202665#discussion_r1230165945
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/odin/default.nix b/pkgs/development/compilers/odin/default.nix
> @@ -38,6 +45,7 @@ in stdenv.mkDerivation rec {
>      mkdir -p $out/bin
>      cp odin $out/bin/odin
>      cp -r core $out/bin/core
> +    cp -r vendor $out/bin/vendor

Here are the relevant lines in the binary source: https://github.com/odin-lang/Odin/blob/3a761395bee4f14c81682d4c21a5aa1e9565959a/src/main.cpp#L2598

Seems like it may be possible to change where odin searches for those libraries by wrapping the binary and setting the `ODIN_ROOT` environment (see https://github.com/odin-lang/Odin/blob/3a761395bee4f14c81682d4c21a5aa1e9565959a/src/build_settings.cpp#L697), I'm unsure though if it will have any other impact on functionality.
