From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix createdump
Date: Wed, 15 Dec 2021 11:46:23 +0000
Message-ID: <150800.rc769550885@nixpkgs.nixlore.dev>
In-Reply-To: <150800.rc769496077@nixpkgs.nixlore.dev>
References: <150800@nixpkgs.nixlore.dev> <150800.rc769496077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150800#discussion_r769550885
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -73,7 +73,7 @@ in stdenv.mkDerivation rec {
>      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/dotnet
>      patchelf --set-rpath "${rpath}" $out/dotnet
>      find $out -type f -name "*.so" -exec patchelf --set-rpath '$ORIGIN:${rpath}' {} \;
> -    find $out -type f -name "apphost" -exec patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath '$ORIGIN:${rpath}' {} \;
> +    find $out -type f \( -name "apphost" -or -name "createdump" \) -exec patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath '$ORIGIN:${rpath}' {} \;

Correct.
