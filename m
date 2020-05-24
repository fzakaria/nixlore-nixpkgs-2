From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guid: fix compilation of Setup.hs and disable tests
Date: Sun, 24 May 2020 08:22:57 +0000
Message-ID: <88754.rc429611880@nixpkgs.nixlore.dev>
In-Reply-To: <88754.rc429609008@nixpkgs.nixlore.dev>
References: <88754@nixpkgs.nixlore.dev> <88754.rc429609008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88754#discussion_r429611880
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -750,4 +750,9 @@ self: super: builtins.intersectAttrs super {
>      '';
>    });
>  
> +  # Fix compilation of Setup.hs and disable tests since it's empty
> +  guid = overrideCabal (super.guid) (drv: {
> +    prePatch = "sed -i '1d' Setup.hs";

> This removes the module declaration at the first line of Setup.hs

Could you add a comment about this right above the line 755?  It should be obvious to anyone why `sed` is being used, and what it is doing, even if they haven't personally looked at the problematic `Setup.hs` file.

Also, could you link to the upstream issue?  This is so that it is easy for us to know when a new (fixed) version is released, so we can remove this override.

--------------------------------------

Two other things:

- Could you rebase this on the `haskell-updates` branch and change the base here on github to `haskell-updates`?  We generally send haskell fixes to the `haskell-updates` branch (not `master`).

- Could you remove `guid` from the list of `broken-packages` in `pkgs/development/haskell-modules/configuration-hackage2nix.yaml`?  If you don't do this, then `broken = true` will always be set in the `pkgs/development/haskell-modules/hackage-packages.nix` file.

- Maybe the comment should be edited to not talk about disabling tests?  It looks like you went back and enabled the tests again.  I guess they didn't end up causing a problem?

------------------

Also, completely unrelated, but I'm surprised you're saying `guid` is a dependency of many packages in the Haskell ecosystem.  I've never heard of it, and it doesn't look like it is a dependency in any other packages in `hackage-packages.nix`.
