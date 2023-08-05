From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_11: init
Date: Sat, 05 Aug 2023 14:28:41 +0000
Message-ID: <247259.rc1285066910@nixpkgs.nixlore.dev>
In-Reply-To: <247259.patch.89b857aa7f6a@nixpkgs.nixlore.dev>
References: <247259@nixpkgs.nixlore.dev> <247259.patch.89b857aa7f6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247259#discussion_r1285066910
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/generic.nix b/pkgs/development/compilers/zig/generic.nix
> @@ -0,0 +1,67 @@
> [...]
> +      --replace "/usr/bin/env" "${coreutils}/bin/env"
> +  '';
> +
> +  preBuild = ''
> +    export ZIG_GLOBAL_CACHE_DIR=$(mktemp -d)
> +  '';
> +
> +  installCheckPhase = ''

```suggestion
  doInstallCheck = true;
  installCheckPhase = ''
```
