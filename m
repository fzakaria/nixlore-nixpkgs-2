From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gephi: 0.9.6 -> 0.10.1
Date: Mon, 29 May 2023 16:21:06 +0000
Message-ID: <234819.rc1209448373@nixpkgs.nixlore.dev>
In-Reply-To: <234819.patch.1f0f072cf6b9@nixpkgs.nixlore.dev>
References: <234819@nixpkgs.nixlore.dev> <234819.patch.1f0f072cf6b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234819#discussion_r1209448373
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/gephi/default.nix b/pkgs/applications/science/misc/gephi/default.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation {
>      cp ${javaPackages.jogl_2_3_2}/share/java/jogl*.jar $out/gephi/modules/ext/org.gephi.visualization/org-jogamp-jogl/
>      cp ${javaPackages.jogl_2_3_2}/share/java/glue*.jar $out/gephi/modules/ext/org.gephi.visualization/org-jogamp-gluegen/
>  
> -    echo "jdkhome=${jdk}" >> $out/etc/gephi.conf
> +    printf "\njdkhome=${jdk}" >> $out/etc/gephi.conf

gephi would fail with `Unrecognized option: --add-opens=java.base/java.net=ALL-UNNAMED`, as this was being added to the `extra_clusters` line instead of a separate one
