From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make-initrd-ng: use goblin instead of shelling out to patchelf and friends
Date: Mon, 01 Aug 2022 20:00:02 +0000
Message-ID: <183941.rc934868243@nixpkgs.nixlore.dev>
In-Reply-To: <183941.patch.de93795b4655@nixpkgs.nixlore.dev>
References: <183941@nixpkgs.nixlore.dev> <183941.patch.de93795b4655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183941#discussion_r934868243
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/make-initrd-ng.nix b/pkgs/build-support/kernel/make-initrd-ng.nix
> @@ -74,10 +74,9 @@ in
> [...]
>    contents = lib.concatMapStringsSep "\n" ({ object, symlink, ... }: "${object}\n${if symlink == null then "" else symlink}") contents + "\n";
>  
> -  nativeBuildInputs = [makeInitrdNGTool patchelf cpio] ++ lib.optional makeUInitrd ubootTools ++ lib.optional strip binutils;
> +  nativeBuildInputs = [makeInitrdNGTool cpio] ++ lib.optional makeUInitrd ubootTools ++ lib.optional strip binutils;
>  
> -} // lib.optionalAttrs strip {
> -  STRIP = "${(binutils.nativeDrv or binutils).targetPrefix}strip";
> +  STRIP = lib.optionalString strip "${(binutils.nativeDrv or binutils).targetPrefix}strip";

As I said, this isn't right. It can't be an empty string. It has to be `null`.
