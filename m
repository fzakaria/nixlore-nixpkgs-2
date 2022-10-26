From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencpn: add darwin support
Date: Wed, 26 Oct 2022 17:08:04 +0000
Message-ID: <197759.rc1005958845@nixpkgs.nixlore.dev>
In-Reply-To: <197759.rc1005519297@nixpkgs.nixlore.dev>
References: <197759@nixpkgs.nixlore.dev> <197759.rc1005519297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197759#discussion_r1005958845
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/opencpn/default.nix b/pkgs/applications/misc/opencpn/default.nix
> @@ -48,9 +51,32 @@ stdenv.mkDerivation rec {
> [...]
> +      sha256 = "sha256-Sb4FE9QJA5kMJi52/x1Az6rMTS3WSURPx4QAhcv2j9E=";
> +    })
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace cmake/TargetSetup.cmake \
> +      --replace '"sw_vers" "-productVersion"' '"echo" "1"'
> +    sed -i '/fixup_bundle/d' CMakeLists.txt

Then move them to the portion that's darwin-only, IMO
