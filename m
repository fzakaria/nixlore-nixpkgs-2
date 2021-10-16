From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Sat, 16 Oct 2021 08:41:32 +0000
Message-ID: <140792.rc730233388@nixpkgs.nixlore.dev>
In-Reply-To: <140792.patch.5a6520a45abe@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.patch.5a6520a45abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r730233388
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -465,6 +465,47 @@ rec {
> [...]
> +   * Note that this only works as intended on Nix >= 2.3.
> +   */
> +  writeStringReferencesToFile = string:
> +    let
> +      context = builtins.getContext string;
> +      derivations = lib.attrNames (lib.filterAttrs (n: v: v ? outputs) context);
> +      filePaths = lib.attrNames (lib.filterAttrs (n: v: v ? path) context);
> +      packages = lib.unique (map (drv: lib.head (builtins.match ".*${builtins.storeDir}[^-]*-(.*)\.drv" drv)) derivations);

Same, `unique` is O(n2). See comment at `allPaths`.
