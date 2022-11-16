From: "evan-goode" <evan-goode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing: 3 -> 4.1.1
Date: Wed, 16 Nov 2022 21:51:10 +0000
Message-ID: <192148.rc1024541203@nixpkgs.nixlore.dev>
In-Reply-To: <192148.rc1014725708@nixpkgs.nixlore.dev>
References: <192148@nixpkgs.nixlore.dev> <192148.rc1014725708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192148#discussion_r1024541203
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -1,73 +1,78 @@
> [...]
> -      --replace 'Messages.showWarning' 'if (false) Messages.showWarning'
> -
> -    ( cd build
> -      substituteInPlace build.xml --replace "jre-download," ""  # do not download jre1.8.0_144
> -      mkdir -p linux/jre1.8.0_144                               # fake dir to avoid error
> -      ant build )
> +    echo "tarring jdk"
> +    tar --checkpoint=10000 -czf build/linux/jdk-17.0.4-amd64.tgz ${jdk}

Processing's build script is looking for `build/linux/jdk-17.0.4-amd64.tgz` but I don't think it matters much which version of Java that file actually contains.

It may be more resilient if we fetched the exact version from https://github.com/adoptium/temurin17-binaries/releases/download/jdk-17.0.4%2B8/OpenJDK17U-jdk_x64_linux_hotspot_17.0.4_8.tar.gz.
