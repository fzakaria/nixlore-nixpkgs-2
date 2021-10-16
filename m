From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Sat, 16 Oct 2021 09:04:30 +0000
Message-ID: <140792.rc730235770@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc730234744@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc730234744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r730235770
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -465,6 +465,47 @@ rec {
> [...]
> +      context = builtins.getContext string;
> +      derivations = lib.attrNames (lib.filterAttrs (n: v: v ? outputs) context);
> +      filePaths = lib.attrNames (lib.filterAttrs (n: v: v ? path) context);
> +      packages = lib.unique (map (drv: lib.head (builtins.match ".*${builtins.storeDir}[^-]*-(.*)\.drv" drv)) derivations);
> +      outputPaths =
> +        lib.flatten
> +          (map
> +            (name: lib.filter (x: lib.isList x) (builtins.split "(${builtins.storeDir}[^-]*-${name})" string))

You'll also want to be a bit more accurate in your regex. Ideally Nix [would provide](https://github.com/NixOS/nix/issues/4677#issuecomment-944887454) a complete output path string, but we'll have to make do for now.

```
nix-repl> :p builtins.split "(${builtins.storeDir}[^-]*-foo)" "STORE=/nix/store;\nsystemctl start bar-foo.service"
[ "STORE=" [ "/nix/store;\nsystemctl start bar-foo" ] ".service" ]

nix-repl> :p builtins.split "(${builtins.storeDir}[^-]*-foo)" "STORE=/nix/store;\n${hello}"                            
[ "STORE=/nix/store;\n/nix/store/15c875mwri8xx3s0gqsdkdw7sqqyv55c-hello-2.10" ]

```
