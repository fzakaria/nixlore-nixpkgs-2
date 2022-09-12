From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet-sdk: fix elf auto patching, add tests, misc cleanup
Date: Mon, 12 Sep 2022 06:44:23 +0000
Message-ID: <190803.rc968036214@nixpkgs.nixlore.dev>
In-Reply-To: <190803.patch.f06519bd9700@nixpkgs.nixlore.dev>
References: <190803@nixpkgs.nixlore.dev> <190803.patch.f06519bd9700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190803#discussion_r968036214
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -77,24 +73,30 @@ stdenv.mkDerivation rec {
> [...]
> -  postFixup = lib.optionalString stdenv.isLinux ''
> -    patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $out/dotnet
> -    patchelf --set-rpath "${rpath}" $out/dotnet
> -    find $out -type f -name "*.so" -exec patchelf --set-rpath '$ORIGIN:${rpath}' {} \;
> -    find $out -type f \( -name "apphost" -or -name "createdump" \) -exec patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" --set-rpath '$ORIGIN:${rpath}' {} \;
> -
> -    wrapProgram $out/bin/dotnet \
> -      --prefix LD_LIBRARY_PATH : ${icu}/lib

Looks like we're not wrapping `icu` anymore, that should probably still be done.
