From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dcm2niix: add support for configuring optional compile-time modules
Date: Sun, 27 Mar 2022 10:20:02 +0000
Message-ID: <165477.rc835884523@nixpkgs.nixlore.dev>
In-Reply-To: <165477.patch.d1c3fea7ecbe@nixpkgs.nixlore.dev>
References: <165477@nixpkgs.nixlore.dev> <165477.patch.d1c3fea7ecbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165477#discussion_r835884523
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/dcm2niix/default.nix b/pkgs/applications/science/biology/dcm2niix/default.nix
> @@ -17,7 +24,23 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ cmake git ];
> -  buildInputs = [ libyamlcpp ];
> +  buildInputs =
> +    lib.optional batchVersion [ libyamlcpp ]
> +    ++ lib.optional withOpenJpeg [ openjpeg openjpeg.dev ]
> +    ++ lib.optional withSystemZlib [ zlib ];

```suggestion
  buildInputs = [ zlib ]
    ++ lib.optional batchVersion libyamlcpp
    ++ lib.optionals withOpenJpeg [ openjpeg openjpeg.dev ];
```
