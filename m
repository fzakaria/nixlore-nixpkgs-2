From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Wed, 05 Jul 2023 22:25:52 +0000
Message-ID: <241741.rc1253716054@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1253716054
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  buildPhase =
> +    if (buildPhase == null) then ''
> +      runHook preBuild
> +      zig build -Drelease-safe -Dcpu=baseline --verbose
> +      runHook postBuild
> +    '' else
> +      buildPhase;

and the defaults lambda paraemeter can be removed
```suggestion
  buildPhase = attrs.buildPhase or ''
    runHook preBuild
    zig build -Drelease-safe -Dcpu=baseline
    runHook postBuild
  '';
```

same suggestion for the other phases as well
