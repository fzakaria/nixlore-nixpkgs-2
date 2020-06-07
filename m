From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] idris2: fix build on MacOS
Date: Sun, 07 Jun 2020 15:20:04 +0000
Message-ID: <89548.rc436373940@nixpkgs.nixlore.dev>
In-Reply-To: <89548.patch.189b0473c638@nixpkgs.nixlore.dev>
References: <89548@nixpkgs.nixlore.dev> <89548.patch.189b0473c638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89548#discussion_r436373940
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
> @@ -22,7 +22,10 @@ stdenv.mkDerivation rec {
>      patchShebangs --build tests
>    '';
>  
> -  makeFlags = [ "PREFIX=$(out)" ];
> +  makeFlags =

```suggestion
  makeFlags = [ "PREFIX=$(out)" ]
    ++ stdenv.lib.optional stdenv.isDarwin "OS=";
```
