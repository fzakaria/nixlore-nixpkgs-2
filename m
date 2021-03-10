From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fselect: fix darwin build
Date: Wed, 10 Mar 2021 19:10:52 +0000
Message-ID: <115790.rc591796835@nixpkgs.nixlore.dev>
In-Reply-To: <115790.patch.79362b94a09f@nixpkgs.nixlore.dev>
References: <115790@nixpkgs.nixlore.dev> <115790.patch.79362b94a09f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115790#discussion_r591796835
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fselect/default.nix b/pkgs/tools/misc/fselect/default.nix
> @@ -14,6 +14,7 @@ rustPlatform.buildRustPackage rec {
>    cargoSha256 = "sha256-vVIanMkc0sPzu0L48oOh8wEEUOckR/AYkz81u4OR+fE=";
>  
>    nativeBuildInputs = [ installShellFiles ];
> +  buildInputs = [ libiconv ];

```suggestion
  buildInputs = lib.optionals stdenv.isDarwin [ libiconv ];
```
