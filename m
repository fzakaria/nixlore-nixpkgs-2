From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: add support for epub
Date: Tue, 18 Jul 2023 14:45:05 +0000
Message-ID: <235203.rc1266886233@nixpkgs.nixlore.dev>
In-Reply-To: <235203.patch.64dfec21b34d@nixpkgs.nixlore.dev>
References: <235203@nixpkgs.nixlore.dev> <235203.patch.64dfec21b34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235203#discussion_r1266886233
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation {
>    # A native compiler is needed to build tools needed at build time
>    depsBuildBuild = [ buildPackages.stdenv.cc perl ];
>  
> -  buildInputs = [ xz.bin bash libintl ]
> +  buildInputs = [ xz.bin bash libintl perlPackages.ArchiveZip ]
>      ++ optionals stdenv.isSunOS [ libiconv gawk ]
>      ++ optional interactive ncurses;

```suggestion
    ++ optional interactive ncurses
    ++ optional epubSupport perlPackages.ArchiveZip;
```
