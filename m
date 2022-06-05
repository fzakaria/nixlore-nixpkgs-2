From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Sun, 05 Jun 2022 21:28:29 +0000
Message-ID: <176464.rc889739038@nixpkgs.nixlore.dev>
In-Reply-To: <176464.r996041938@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.r996041938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r889739038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/json-glib/default.nix b/pkgs/development/libraries/json-glib/default.nix
> @@ -6,19 +6,46 @@
> [...]
> +    depsBuildBuild = [ pkgsBuildBuild.makeBinaryWrapper ];
> +  } ''
> +    makeWrapper ${buildPackages.gobject-introspection.dev}/bin/g-ir-scanner \
> +      $out/bin/g-ir-scanner \
> +      --inherit-argv0 \
> +      --add-flags '--use-binary-wrapper=${stdenv.hostPlatform.emulator buildPackages}' \
> +      --add-flags '--use-ldd-wrapper=${buildPackages.prelink}/bin/prelink-rtld' \
> +      --add-flags '--add-include-path=${buildPackages.gobject-introspection.dev}/share/gir-1.0'

```suggestion
        --inherit-argv0 \
        --add-flags '--use-binary-wrapper=${stdenv.hostPlatform.emulator buildPackages}' \
        --add-flags '--use-ldd-wrapper=${buildPackages.prelink}/bin/prelink-rtld' \
        --add-flags '--add-include-path=${buildPackages.gobject-introspection.dev}/share/gir-1.0'
```
