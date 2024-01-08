From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 08 Jan 2024 23:06:15 +0000
Message-ID: <190129.rc1445456205@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r1445456205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/sdk/stage0.nix b/pkgs/development/compilers/dotnet/sdk/stage0.nix
> @@ -0,0 +1,104 @@
> [...]
> +        drv = builtins.unsafeDiscardOutputDependency pkg.drvPath;
> +      in
> +        writeShellScript "fetch-dotnet-sdk-deps" ''
> +          set -euo pipefail
> +          export PATH="${with pkgsBuildHost; lib.makeBinPath [ nix ]}":$PATH
> +
> +          # this needs > 16G
> +          export TMPDIR=/var/tmp

That directory seems to be occupied by systemd things and I am not sure if we can just dump 16GB there.
