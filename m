From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing: 3 -> 4.1.1
Date: Sat, 05 Nov 2022 20:52:21 +0000
Message-ID: <192148.rc1014725660@nixpkgs.nixlore.dev>
In-Reply-To: <192148.patch.68ef099f5343@nixpkgs.nixlore.dev>
References: <192148@nixpkgs.nixlore.dev> <192148.patch.68ef099f5343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192148#discussion_r1014725660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,78 @@
> [...]
> -      ant build )
> +    echo "tarring jdk"
> +    tar --checkpoint=10000 -czf build/linux/jdk-17.0.4-amd64.tgz ${jdk}
> +    cp ${ant}/lib/ant/lib/{ant.jar,ant-launcher.jar} app/lib/
> +    mkdir -p core/library
> +    ln -s ${javaPackages.jogl_2_3_2}/share/java/* core/library/
> +    cp ${vaqua} app/lib/VAqua9.jar
> +    cp ${flatlaf} app/lib/flatlaf.jar

Can we use symlinks here?
