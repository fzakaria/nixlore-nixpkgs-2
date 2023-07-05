From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Wed, 05 Jul 2023 18:56:13 +0000
Message-ID: <241741.rc1253506670@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1253504365@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1253504365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1253506670
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  postConfigure = ''
> +    export XDG_CACHE_HOME=$(mktemp -d)
> +  '';
> +
> +  buildPhase =
> +    if (buildPhase == null) then ''
> +      runHook preBuild
> +      zig build --verbose

It doesnt build it the second time. The install command is behind the build command. All it does is move the result to $out.
