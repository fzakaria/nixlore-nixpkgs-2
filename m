From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: 3.7.0 -> 3.7.1 and add package tests
Date: Sun, 16 Jul 2023 20:57:35 +0000
Message-ID: <243422.rc1264746369@nixpkgs.nixlore.dev>
In-Reply-To: <243422.patch.bfe4db82ae0c@nixpkgs.nixlore.dev>
References: <243422@nixpkgs.nixlore.dev> <243422.patch.bfe4db82ae0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243422#discussion_r1264746369
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/tests.nix b/pkgs/development/libraries/gdal/tests.nix
> @@ -0,0 +1,46 @@
> [...]
> +  inherit (gdal) pname version;
> +
> +in
> +runCommand "${pname}-tests" {
> +  nativeBuildInputs = [ gdal ];
> +  meta.timeout = 60;
> +} ''
> +    # test version

Is there an implicit `errexit` here, or should it be set?
