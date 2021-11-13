From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] processing: 3 -> 4
Date: Sat, 13 Nov 2021 18:21:14 +0000
Message-ID: <145778.rc748750633@nixpkgs.nixlore.dev>
In-Reply-To: <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
References: <145778@nixpkgs.nixlore.dev> <145778.patch.2bfce4781795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145778#discussion_r748750633
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,94 @@
> [...]
> -    ( cd build
> -      substituteInPlace build.xml --replace "jre-download," ""  # do not download jre1.8.0_144
> -      mkdir -p linux/jre1.8.0_144                               # fake dir to avoid error
> -      ant build )
> +    tar --checkpoint=10000 -czf build/linux/jdk-11.0.12.tgz ${jdk11}
> +    cp ${ant}/lib/ant/lib/{ant.jar,ant-launcher.jar} app/lib/
> +    mkdir -p core/library
> +    cp ${javaPackages.jogl_2_3_2}/share/java/* core/library/

```suggestion
    ln ${javaPackages.jogl_2_3_2}/share/java/* core/library/
```
