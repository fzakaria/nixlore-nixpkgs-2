From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Mon, 18 Oct 2021 13:16:04 +0000
Message-ID: <140792.rc730910196@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc730234744@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc730234744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r730910196
X-GitHub-Login: talyz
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

Yeah, it should be more accurate now - as accurate as I could make it. It should also handle outputs now, which I forgot about, and increases complexity quite a bit. Added both the `zlib.dev` and `systemctl` test case to the test.
