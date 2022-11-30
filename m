From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing: 3 -> 4.1.1
Date: Wed, 30 Nov 2022 15:38:29 +0000
Message-ID: <192148.rc1036129573@nixpkgs.nixlore.dev>
In-Reply-To: <192148.rc1014725708@nixpkgs.nixlore.dev>
References: <192148@nixpkgs.nixlore.dev> <192148.rc1014725708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192148#discussion_r1036129573
X-GitHub-Login: SuperSandro2000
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

I don't think we want to fetch the exact version.
