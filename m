From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.7 -> 5.9
Date: Fri, 03 Mar 2023 17:36:57 +0000
Message-ID: <205299.rc1124803949@nixpkgs.nixlore.dev>
In-Reply-To: <205299.patch.20b50b7a8f85@nixpkgs.nixlore.dev>
References: <205299@nixpkgs.nixlore.dev> <205299.patch.20b50b7a8f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205299#discussion_r1124803949
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -118,14 +134,17 @@ stdenv.mkDerivation rec {
> [...]
>  
>      makeWrapper ${jdk}/bin/java $out/bin/JabRef \
>        "''${gappsWrapperArgs[@]}" \
>        --suffix PATH : ${lib.makeBinPath [ xdg-utils ]} \
>        --add-flags "-Djava.library.path=$out/lib/ --patch-module org.jabref=$out/share/java/jabref/resources/main" \
> -      --add-flags "$DEFAULT_JVM_OPTS"
> +      --add-flags "$DEFAULT_JVM_OPTS" \
> +      --prefix LD_LIBRARY_PATH : ${rpath}

```suggestion
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libXxf86vm libXtst ]}
```
but more importantly: did you try to use patchelf?
