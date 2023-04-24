From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost182: init at 1.82.0
Date: Mon, 24 Apr 2023 20:03:30 +0000
Message-ID: <227057.rc1175730449@nixpkgs.nixlore.dev>
In-Reply-To: <227057.rc1175728415@nixpkgs.nixlore.dev>
References: <227057@nixpkgs.nixlore.dev> <227057.rc1175728415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227057#discussion_r1175730449
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/boost-build/default.nix b/pkgs/development/tools/boost-build/default.nix
> @@ -39,6 +39,8 @@ stdenv.mkDerivation {
>    postPatch = ''
>      substituteInPlace src/build-system.jam \
>      --replace "default-toolset = darwin" "default-toolset = clang-darwin"
> +  '' + lib.optionalString (lib.versionAtLeast version "1.82") ''

Nicely done! Thanks for the suggestion!!
