From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Sun, 30 Jul 2023 10:51:55 +0000
Message-ID: <226734.rc1278548325@nixpkgs.nixlore.dev>
In-Reply-To: <226734@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#discussion_r1278548325
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/microsoft-wil/default.nix b/pkgs/development/libraries/microsoft-wil/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "Microsoft";
> +    repo = "wil";
> +    rev = "v${version}";
> +    hash = "sha256-5DBJDgwZljfiCFMPlPE9aZ41rKnEVzLUcxRTgxqPWHw=";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +  buildInputs = [ gtest ];

Is `gtest` really needed at runtime? I would expect it in `nativeCheckInputs`.
