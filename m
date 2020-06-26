From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansifilter: extend build to include Darwin
Date: Fri, 26 Jun 2020 10:21:27 +0000
Message-ID: <91532.rc446099521@nixpkgs.nixlore.dev>
In-Reply-To: <91532.patch.56f19490924a@nixpkgs.nixlore.dev>
References: <91532@nixpkgs.nixlore.dev> <91532.patch.56f19490924a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91532#discussion_r446099521
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ansifilter/default.nix b/pkgs/tools/text/ansifilter/default.nix
> @@ -12,6 +12,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [ boost lua ];
>  
> +  postPatch = if !stdenv.isDarwin then "" else ''
> +    substituteInPlace src/makefile --replace CC=g++ CC=clang++
> +  '';

This can be made more generic with:

```suggestion
  postPatch = ''
    substituteInPlace src/makefile --replace "CC=g++" "CC=c++"
  '';
```

This has the added benefit that it would also work on Linux with another C++ compiler (e.g. `clang++`).
