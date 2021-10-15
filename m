From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Fri, 15 Oct 2021 16:04:33 +0000
Message-ID: <140792.rc729948332@nixpkgs.nixlore.dev>
In-Reply-To: <140792.patch.5a6520a45abe@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.patch.5a6520a45abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r729948332
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -465,6 +465,47 @@ rec {
> [...]
> +   * removed from the wrapper derivation's closure. Putting the
> +   * necessary output paths in the new string is however not very
> +   * straightforward - the attrset returned by `getContext' contains
> +   * only references to derivations' .drv-paths, not their output
> +   * paths. In order to "convert" them, we try to extract the
> +   * corresponding paths from the original string using regex.
> +   *
> +   * Note that this only works as intended on Nix >= 2.3.

Keep this line in place though.
