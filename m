From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octofetch: init at 0.3.1
Date: Sun, 31 Oct 2021 20:30:42 +0000
Message-ID: <143831.rc739872392@nixpkgs.nixlore.dev>
In-Reply-To: <143831.patch.01fa915659c0@nixpkgs.nixlore.dev>
References: <143831@nixpkgs.nixlore.dev> <143831.patch.01fa915659c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143831#discussion_r739872392
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/octofetch/default.nix b/pkgs/tools/misc/octofetch/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-ciBFTVdHotjifNAoXJjI9CumyK98OkMmfWMbrEldlNI=";
> +  };
> +
> +  cargoSha256 = "sha256-Gzemm5HY6YwlxesQlil6R+34OtAeU2k7f/9+Lll3i8k=";
> +
> +  nativeBuildInputs = [ pkg-config openssl ];
> +

```suggestion
  nativeBuildInputs = [ pkg-config openssl ];
```

Is openssl only linked against or do we need some binary? If we need no binary please move it to buildInputs. Also the envs in preBuild are maybe already enough and we don't need an entry here at all.
