From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 05:44:24 +0000
Message-ID: <189397.rc961306762@nixpkgs.nixlore.dev>
In-Reply-To: <189397.patch.322e4d8fa39a@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.patch.322e4d8fa39a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961306762
X-GitHub-Login: Mindavi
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

Sounds very hacky :)
