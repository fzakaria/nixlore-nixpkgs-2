From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoconf: build offline html documentation
Date: Sun, 08 May 2022 22:44:07 +0000
Message-ID: <172103.rc867550942@nixpkgs.nixlore.dev>
In-Reply-To: <172103.patch.c92da1d050db@nixpkgs.nixlore.dev>
References: <172103@nixpkgs.nixlore.dev> <172103.patch.c92da1d050db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172103#discussion_r867550942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
> @@ -19,8 +20,10 @@ stdenv.mkDerivation rec {
>      ./2.71-fix-race.patch
>    ];
>  
> -  nativeBuildInputs = [ m4 perl ];
> +  nativeBuildInputs = [ m4 perl texinfo ];
>    buildInputs = [ m4 ];
> +  postBuild = "make html";
> +  postInstall = "make install-html";

```suggestion
  postBuild = "
    make html
  ";

  postInstall = "
    make install-html
  ";
```
