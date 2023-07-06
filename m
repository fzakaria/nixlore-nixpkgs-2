From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 17:15:58 +0000
Message-ID: <241741.rc1254716572@nixpkgs.nixlore.dev>
In-Reply-To: <241741.r1516918217@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.r1516918217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254716572
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postConfigure = attrs.postConfigure or ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  buildPhase = attrs.buildPhase or ''
> +    runHook preBuild
> +    zig build ${zigDefaultBuildFlags} ${zigBuildFlags}

```suggestion
    zig build ${finalAttrs.zigDefaultBuildFlags} ${finalAttrs.zigBuildFlags}
```
