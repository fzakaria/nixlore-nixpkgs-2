From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rsactftool: init at unstable-2022-07-28
Date: Sat, 06 Aug 2022 18:29:51 +0000
Message-ID: <184550.rc939559355@nixpkgs.nixlore.dev>
In-Reply-To: <184550.patch.243ed9798728@nixpkgs.nixlore.dev>
References: <184550@nixpkgs.nixlore.dev> <184550.patch.243ed9798728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184550#discussion_r939559355
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/msieve/default.nix b/pkgs/applications/science/math/msieve/default.nix
> @@ -17,15 +22,17 @@ stdenv.mkDerivation rec {
>    makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" "all" ];
>  
>    installPhase = ''
> -    mkdir -p $out/bin/
> +    mkdir -p $out/bin/ $out/lib/ $out/include/
>      cp msieve $out/bin/
> +    cp libmsieve.* $out/lib/
> +    cp include/msieve.h $out/include/

Could these be put into separate outputs instead? Something like...
```nix
outputs = [ "out" "lib" "dev" ];
...
installPhase = ''
    mkdir -p $out/bin $lib/lib $dev/include
    cp msieve $out/bin/
    cp libmsieve.* $lib/lib/
    cp include/msieve.h $dev/include/
'';
```
