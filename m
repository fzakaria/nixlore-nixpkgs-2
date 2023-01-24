From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter.engine: init
Date: Tue, 24 Jan 2023 19:55:18 +0000
Message-ID: <212328.rc1085852350@nixpkgs.nixlore.dev>
In-Reply-To: <212328@nixpkgs.nixlore.dev>
References: <212328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212328#discussion_r1085852350
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flutter-engine/default.nix b/pkgs/development/libraries/flutter-engine/default.nix
> @@ -0,0 +1,283 @@
> [...]
> +    ${concatStringsSep "\n" (builtins.attrValues (builtins.mapAttrs (runtimeMode: pkg: ''
> +      cp -r -P --no-preserve=ownership ${pkg}/lib/flutter/out/${runtimeMode} $out/lib/flutter/out/${runtimeMode}
> +      substituteAll ${./flutter-engine.pc} $out/lib/pkgconfig/flutter-engine-${runtimeMode}.pc
> +    '') runtimeModes))}
> +  '';
> +
> +  meta = {
> +    description = "The engine for Flutter";

description should be something like

> framework for building beautiful, natively compiled, multi-platform applications from a single codebase
