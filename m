From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lsd: 0.23.1 -> 1.0.0, modernise packages, thin out maintainers
Date: Mon, 28 Aug 2023 12:52:16 +0000
Message-ID: <251831.rc1307385514@nixpkgs.nixlore.dev>
In-Reply-To: <251831.patch.1d96a0fb970c@nixpkgs.nixlore.dev>
References: <251831@nixpkgs.nixlore.dev> <251831.patch.1d96a0fb970c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251831#discussion_r1307385514
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lsd/default.nix b/pkgs/tools/misc/lsd/default.nix
> @@ -9,23 +9,26 @@
> [...]
> +    owner = "lsd-rs";
> +    repo = "lsd";
> +    rev = "v${version}";
> +    hash = "sha256-syT+1LNdigUWkfJ/wkbY/kny2uW6qfpl7KmW1FjZKR8=";
>    };
>  
> -  cargoSha256 = "sha256-t7J7hIbLlRq99Yd2/3Zn+PbHhJtaJRdDluDXN0Hp/Jc=";
> +  cargoHash = "sha256-viLr76Bq9OkPMp+BoprQusMDgx59nbevVi4uxjZ+eZg=";

Would you mind adding the following?
```nix
buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
```
Besides that, LGTM
