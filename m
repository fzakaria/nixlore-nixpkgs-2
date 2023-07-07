From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Fri, 07 Jul 2023 21:17:10 +0000
Message-ID: <241741.rc1256489764@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1256489764
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/zig/build-zig-package/default.nix b/pkgs/build-support/zig/build-zig-package/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation (attrs // {
> +  inherit strictDeps;
> +  nativeBuildInputs = [ zig ] ++ nativeBuildInputs;
> +
> +  buildPhase = attrs.buildPhase or ''
> +    runHook preBuild
> +    export HOME=$(mktemp -d)
> +    zig build -Drelease-safe -Dcpu=baseline $zigBuildFlags

Is `zigBuildFlags` an environment variable?
