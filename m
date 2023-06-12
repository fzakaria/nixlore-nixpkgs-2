From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 12 Jun 2023 18:11:09 +0000
Message-ID: <217229.rc1227061438@nixpkgs.nixlore.dev>
In-Reply-To: <217229.rc1226484409@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev> <217229.rc1226484409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1227061438
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/buildZigmodPackage.nix b/pkgs/development/tools/zigmod/buildZigmodPackage.nix
> @@ -0,0 +1,78 @@
> [...]
> +    tar -xf ${deps} -C $sourceRoot/${depsDir}
> +  '' + postUnpack;
> +
> +  buildPhase = attrs.buildPhase or ''
> +    runHook preBuild
> +
> +    zigmod fetch
> +    zig build -Drelease-safe -Dcpu=baseline --prefix $out

Added the `buildFlags` attribute.
