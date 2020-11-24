From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix broken rpath on Darwin
Date: Tue, 24 Nov 2020 18:45:41 +0000
Message-ID: <104593.rc529801221@nixpkgs.nixlore.dev>
In-Reply-To: <104593.rc529771821@nixpkgs.nixlore.dev>
References: <104593@nixpkgs.nixlore.dev> <104593.rc529771821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104593#discussion_r529801221
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/ghostscript/default.nix b/pkgs/misc/ghostscript/default.nix
> @@ -103,8 +103,11 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  # version string may have 3 elements; dynamic library naming only contains the first 2
> +  dylib_version = lib.versions.majorMinor version;
>    preFixup = lib.optionalString stdenv.isDarwin ''
> -    install_name_tool -change libgs.dylib.${version} $out/lib/libgs.dylib.${version} $out/bin/gs
> +    install_name_tool -change libgs.dylib.$dylib_version $out/lib/libgs.dylib.$dylib_version $out/bin/gs
> +    $out/bin/gs --version

Good point. Consider:
```nix
doInstallCheck = true;
installCheckPhase = ''
  runHook preInstallCheck

  "$out"/bin/gs --version

  runHook postInstallCheck
'';
```
