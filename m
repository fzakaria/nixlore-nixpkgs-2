From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Fri, 15 Oct 2021 10:00:28 +0000
Message-ID: <140792.rc729687765@nixpkgs.nixlore.dev>
In-Reply-To: <140792.rc729681840@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.rc729681840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r729687765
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

Could you refactor this logic into a new function `writeStringReferencesToFile` and use my earlier suggestion for backcompat?
For testing you could write an independent test. The existing test is quite complicated because it asserts equivalence with `nix-store -q` commands, which I don't think is relevant for this function. For this function I think you can just check the output of the function using a `runCommand` derivation. It think it's ok to assume Nix >=2.3 for the test.
