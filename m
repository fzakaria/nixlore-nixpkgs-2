From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 13:24:00 +0000
Message-ID: <189397.rc961675894@nixpkgs.nixlore.dev>
In-Reply-To: <189397.rc961306762@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.rc961306762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961675894
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/graphene/default.nix b/pkgs/development/libraries/graphene/default.nix
> @@ -70,17 +72,18 @@ stdenv.mkDerivation rec {
> [...]
>      "-Dinstalled_test_datadir=${placeholder "installedTests"}/share"
>      "-Dinstalled_test_bindir=${placeholder "installedTests"}/libexec"
>    ];
>  
>    doCheck = true;
>  
>    postPatch = ''
> +    substituteInPlace tests/meson.build \

wonder why i did that instead of just making the installedTests conditional on host == build
changed it to that
