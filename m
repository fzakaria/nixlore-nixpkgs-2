From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Mon, 09 Oct 2023 02:35:55 +0000
Message-ID: <235226.rc1349825768@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1340573123@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1340573123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1349825768
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +  patches = [
> +    ./remove-conan.patch
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace cmake/common.cmake \
> +      --replace  "\''${RAGEL_BIN}" "${ragel}/bin/ragel" \
> +      --replace "\''${YASM_BIN}" "${yasm}/bin/yasm"

Neither package has mainProgram set yet, and using getExe will cause a warning.😞
