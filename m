From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yaml-cpp*: Refactor, rename, adopt
Date: Tue, 31 Jan 2023 14:33:02 +0000
Message-ID: <213490.rc1092019316@nixpkgs.nixlore.dev>
In-Reply-To: <213490.patch.c9b4c7dccdbf@nixpkgs.nixlore.dev>
References: <213490@nixpkgs.nixlore.dev> <213490.patch.c9b4c7dccdbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213490#discussion_r1092019316
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yaml-cpp/0.3.0.nix b/pkgs/development/libraries/yaml-cpp/0.3.0.nix
> @@ -0,0 +1,38 @@
> [...]
> +    "-DYAML_CPP_BUILD_TOOLS=${lib.boolToString doCheck}"
> +    "-DBUILD_SHARED_LIBS=${lib.boolToString (!stdenv.hostPlatform.isStatic)}"
> +  ];
> +
> +  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +
> +  meta = with lib; {
> +    inherit (src.meta) homepage;

Please write the url literal.
