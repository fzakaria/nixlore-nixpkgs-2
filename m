From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.7 -> 5.9
Date: Fri, 03 Mar 2023 18:00:12 +0000
Message-ID: <205299.rc1124832736@nixpkgs.nixlore.dev>
In-Reply-To: <205299.rc1124803949@nixpkgs.nixlore.dev>
References: <205299@nixpkgs.nixlore.dev> <205299.rc1124803949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205299#discussion_r1124832736
X-GitHub-Login: linsui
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

Those .so files are in jars. I guess if I want to patchelf I need to unpack the jar then repack it. I'll have a try.
