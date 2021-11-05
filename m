From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Fri, 05 Nov 2021 19:49:23 +0000
Message-ID: <144772.rc743937002@nixpkgs.nixlore.dev>
In-Reply-To: <144772.r799271553@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev> <144772.r799271553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#discussion_r743937002
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-core/core.nix b/pkgs/development/embedded/arduino/arduino-core/core.nix
> @@ -0,0 +1,248 @@
> [...]
> +  # So we don't accidentally mess with firmware files
> +  dontStrip = true;
> +  dontPatchELF = true;
> +
> +  preFixup = ''
> +    for file in $(find $out -type f \( -perm /0111 -o -name \*.so\* \) ); do
> +        patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
> +        patchelf --set-rpath ${rpath}:$out/lib $file || true

```suggestion
      patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$file" || true
      patchelf --set-rpath ${rpath}:$out/lib $file || true
```
