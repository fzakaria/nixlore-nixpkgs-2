From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Mon, 18 Oct 2021 18:41:29 +0000
Message-ID: <140792.rc731214401@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc730232843@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc730232843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r731214401
X-GitHub-Login: roberth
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

I'm surprised, but fair enough. No need to blow up the scope here.
