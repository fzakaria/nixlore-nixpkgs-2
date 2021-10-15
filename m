From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Fri, 15 Oct 2021 15:57:15 +0000
Message-ID: <140792.rc729943320@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc729681840@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc729681840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r729943320
X-GitHub-Login: roberth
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

The file move can wait. I'll have a closer look at the test later.
