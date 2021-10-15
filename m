From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Fri, 15 Oct 2021 15:48:38 +0000
Message-ID: <140792.rc729937027@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc729681840@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc729681840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r729937027
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -209,11 +209,67 @@ rec {
> [...]
> +                # straightforward - the attrset returned by getContext
> +                # contains only references to derivations' .drv-paths,
> +                # not their output paths. In order to "convert" them,
> +                # we try to extract the corresponding paths from the
> +                # original string using regex.
> +                virtualisation.additionalPaths =
> +                  let
> +                    context = builtins.getContext testScript';

Okay, this should be done now. Writing the test, I also discovered some cases I didn't handle correctly and had to add fixes for (multiple references to the same derivation and different derivations with the same name, for example). The file move will have to be accommodated either here or in #141746, depending on which is merged first.
