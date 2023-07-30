From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Sun, 30 Jul 2023 11:15:04 +0000
Message-ID: <226734.rc1278551357@nixpkgs.nixlore.dev>
In-Reply-To: <226734.r1553624534@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev> <226734.r1553624534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1278551357
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/microsoft-wil/default.nix b/pkgs/development/libraries/microsoft-wil/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-DWIL_BUILD_PACKAGING=OFF"
> +    # Unit tests require downloads via nuget
> +    "-DWIL_BUILD_TESTS=OFF"
> +  ];
> +
> +  doCheck = true;

One disables building tests, the other enables the test phase. That doesn't make sense. Means we can likely also drop gtest.
