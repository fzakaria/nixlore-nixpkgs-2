From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octofetch: init at 0.3.1
Date: Fri, 05 Nov 2021 19:05:03 +0000
Message-ID: <143831.rc743913301@nixpkgs.nixlore.dev>
In-Reply-To: <143831.patch.01fa915659c0@nixpkgs.nixlore.dev>
References: <143831@nixpkgs.nixlore.dev> <143831.patch.01fa915659c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143831#discussion_r743913301
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/octofetch/default.nix b/pkgs/tools/misc/octofetch/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-Gzemm5HY6YwlxesQlil6R+34OtAeU2k7f/9+Lll3i8k=";
> +
> +  preBuild = ''
> +    export OPENSSL_DIR=${openssl.dev}
> +    export OPENSSL_LIB_DIR=${openssl.out}/lib
> +  '';

This is an alternate way to specify the dependencies. However , I think sandro was trying to imply:
```suggestion
  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ openssl ];
```
