From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpg123: fix cross-compile to windows
Date: Thu, 22 Apr 2021 00:32:48 +0000
Message-ID: <120076.rc617982077@nixpkgs.nixlore.dev>
In-Reply-To: <120076.patch.897c8e6982de@nixpkgs.nixlore.dev>
References: <120076@nixpkgs.nixlore.dev> <120076.patch.897c8e6982de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120076#discussion_r617982077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -14,26 +16,27 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-UCqX4Nk1vn432YczgCHY8wG641wohPKoPVnEtSRm7wY=";
>    };
>  
> -  outputs = [ "out" "conplay" ];
> +  outputs = [ "out" ] ++ lib.optional withConplay "conplay";
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = lib.optional withConplay makeWrapper;

```suggestion
  nativeBuildInputs = lib.optionals withConplay [ makeWrapper ];
```
