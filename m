From: "DerickEddington" <DerickEddington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comixcursors: init at 0.9.2
Date: Sat, 19 Feb 2022 00:20:37 +0000
Message-ID: <160069.rc810412642@nixpkgs.nixlore.dev>
In-Reply-To: <160069.rc810160308@nixpkgs.nixlore.dev>
References: <160069@nixpkgs.nixlore.dev> <160069.rc810160308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160069#discussion_r810412642
X-GitHub-Login: DerickEddington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/comixcursors/default.nix b/pkgs/data/icons/comixcursors/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +
> +  outputs = let
> +    default = "Opaque_Black";
> +  in
> +    # Have the most-traditional variant be the default output (as the first).
> +    # Even with outputsToInstall=[], the default/first still has an effect on
> +    # some Nix tools (e.g. nix-build).
> +    [ default ] ++ (remove default variants)

My reasons for this dance are:

1. It enables potentially changing the default/first output in the future by only changing the value of the `default` variable, which I thought is good for maintenance, without needing to reorder the sub-values of the `dimensions` variable (which determine the order of the `variants` value).

2. I thought the first output, sometimes used as default, should be `"Opaque_Black"`, but the first element of `variants` is `"Black"` which is translucent.  If `variants` was just used as-is, with the current order of `dimensions` sub-values, then the first would not be what I intended; and, also, I intended `dimensions` to have its current order because I thought that is the most logical and readable.

I'd be fine with changing these aspects however you want - maybe change the order of only `dimensions.opacity` so that `"Opaque_Black"` is first?  Or we could accept translucent `"Black"` as the first/default (maybe the creator of Comix Cursors intended translucency to be the default, given their naming scheme)?

(Note that the first output is only used as default by some things like `nix-build`, but is **not** used as default by things like `nixos-rebuild` because I made this package have `outputsToInstall = []`.)

Thanks for the review!
