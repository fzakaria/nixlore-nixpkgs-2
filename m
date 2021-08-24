From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] StarUML: 2.8.1 -> 4.0.1
Date: Tue, 24 Aug 2021 21:55:08 +0000
Message-ID: <135599.rc695244047@nixpkgs.nixlore.dev>
In-Reply-To: <135599.patch.e7ba48d87d03@nixpkgs.nixlore.dev>
References: <135599@nixpkgs.nixlore.dev> <135599.patch.e7ba48d87d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135599#discussion_r695244047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/staruml/default.nix b/pkgs/tools/misc/staruml/default.nix
> @@ -30,25 +39,23 @@ stdenv.mkDerivation rec {
> [...]
> -    for binary in StarUML Brackets-node; do
> -      ${patchelf}/bin/patchelf \
> -        --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> -        $out/bin/$binary
> -      wrapProgram $out/bin/$binary \
> -        --prefix LD_LIBRARY_PATH : $out/lib:${LD_LIBRARY_PATH}
> -    done
> +    ${patchelf}/bin/patchelf \

```suggestion
    patchelf \
```
and add patchelf to nativeBuildInputs.
