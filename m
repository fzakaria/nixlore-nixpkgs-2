From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.10
Date: Fri, 23 Jul 2021 17:03:43 +0000
Message-ID: <128440.rc675710465@nixpkgs.nixlore.dev>
In-Reply-To: <128440.patch.3d540f82930d@nixpkgs.nixlore.dev>
References: <128440@nixpkgs.nixlore.dev> <128440.patch.3d540f82930d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128440#discussion_r675710465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix b/pkgs/applications/networking/instant-messengers/ricochet-refresh/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    pushd $out/bin
> +    for file in ricochet-refresh tor; do
> +      patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} --set-rpath ${rpath} $file
> +    done
> +    popd
> +
> +    # trigger running of copyDesktop Items
> +    runHook postInstall

```suggestion
    runHook preInstall

    mkdir -p $out/share/pixmaps
    mv ricochet-refresh/ricochet-refresh.png $out/share/pixmaps/ricochet-refresh.png
    mv ricochet-refresh $out/bin

    pushd $out/bin
    for file in ricochet-refresh tor; do
      patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} --set-rpath ${rpath} $file
    done
    popd

    runHook postInstall
```
