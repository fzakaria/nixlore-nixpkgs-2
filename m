From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Sat, 01 Apr 2023 00:38:12 +0000
Message-ID: <222407.rc1155026920@nixpkgs.nixlore.dev>
In-Reply-To: <222407.patch.ff178bb18f21@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev> <222407.patch.ff178bb18f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#discussion_r1155026920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -80,7 +83,12 @@ assert javacSupport -> openjdk11 != null;
> [...]
>    wxPackages2 = if stdenv.isDarwin then [ wxGTK ] else wxPackages;
> -
> +  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
> +  hipeSupport = !isCross && enableHipe;
> +  crossPatch = optionalString isCross ''
> +    substituteInPlace erts/emulator/Makefile.in \
> +      --replace '`utils/find_cross_ycf`' '${pkgsBuildBuild.beam_minimal.interpreters.erlang}/lib/erlang/erts-*/bin/yielding_c_fun'
> +  '';

```suggestion
```
