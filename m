From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Mon, 18 Oct 2021 13:10:51 +0000
Message-ID: <140792.rc730905483@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc730232843@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc730232843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r730905483
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -465,6 +465,47 @@ rec {
> [...]
> +      filePaths = lib.attrNames (lib.filterAttrs (n: v: v ? path) context);
> +      packages = lib.unique (map (drv: lib.head (builtins.match ".*${builtins.storeDir}[^-]*-(.*)\.drv" drv)) derivations);
> +      outputPaths =
> +        lib.flatten
> +          (map
> +            (name: lib.filter (x: lib.isList x) (builtins.split "(${builtins.storeDir}[^-]*-${name})" string))
> +            packages);
> +      allPaths = lib.concatStringsSep "\n" (lib.unique (filePaths ++ outputPaths));

While this is probably true, it doesn't seem to translate to any real performance benefit, at least not in the following test:
```nix
{ pkgs ? (import <nixpkgs>) {}}:
let
  uniqueStrings = x: pkgs.lib.attrNames (pkgs.lib.listToAttrs (map (name: { inherit name; value = null; }) x));
  testText = pkgs.lib.stringToCharacters (builtins.readFile /etc/ssl/certs/ca-bundle.crt);
in
uniqueStrings testText
#pkgs.lib.unique testText
```
Both functions execute in ~2s and the test case should be much more taxing than any real file.

If you still prefer we use your version, I would at least suggest we make it a real library function, since it would otherwise make the code much less readable.
