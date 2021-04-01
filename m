From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland: fix build on non-Linux
Date: Thu, 01 Apr 2021 22:13:08 +0000
Message-ID: <118276.rc605974128@nixpkgs.nixlore.dev>
In-Reply-To: <118276.patch.ae758ea389ca@nixpkgs.nixlore.dev>
References: <118276@nixpkgs.nixlore.dev> <118276.patch.ae758ea389ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118276#discussion_r605974128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
> @@ -71,16 +78,16 @@ stdenv.mkDerivation rec {
>    ];
>  
>    buildInputs = [
> -    libffi
>      expat
>      libxml2
> -  ] ++ lib.optionals withDocumentation [
> +  ] ++ lib.optional withLibraries libffi

```suggestion
  ] ++ lib.optionals withLibraries [ libffi ]
```
