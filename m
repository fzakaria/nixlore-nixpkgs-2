From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 17:40:11 +0000
Message-ID: <212328.rc1085672672@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085672672
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/default.nix b/pkgs/development/libraries/flutter-engine/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/flutter $out/lib/pkgconfig
> +
> +    ${concatStringsSep "\n" (builtins.attrValues (builtins.mapAttrs (runtimeMode: pkg: ''
> +      cp -r -P --no-preserve=ownership,mode ${pkg}/lib/flutter/${runtimeMode} $out/lib/flutter/${runtimeMode}

```diff
-      cp -r -P --no-preserve=ownership,mode ${pkg}/lib/flutter/${runtimeMode} $out/lib/flutter/${runtimeMode}
+      cp -r -P --no-preserve=ownership,mode ${pkg}/lib/flutter/out/${runtimeMode} $out/lib/flutter/${runtimeMode}
```
