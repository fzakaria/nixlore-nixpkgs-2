From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.packages.ghc9xx.aeson-diff: Fix build by jailbreaking
Date: Wed, 16 Feb 2022 01:26:00 +0000
Message-ID: <160196.rc807456367@nixpkgs.nixlore.dev>
In-Reply-To: <160196.patch.76634b59e1e0@nixpkgs.nixlore.dev>
References: <160196@nixpkgs.nixlore.dev> <160196.patch.76634b59e1e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160196#discussion_r807456367
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
> @@ -81,6 +81,7 @@ self: super: {
>    extra = dontCheck super.extra;
>  
>    # Jailbreaks & Version Updates
> +  aeson-diff = doJailbreak super.aeson-diff;

We generally try to add links directly in the code as comments, so that other people coming by know when things like `doJailbreak` can be removed.

Would you be able to add a comment here (and the other file as well), pointing to https://github.com/thsutton/aeson-diff/pull/58 and saying that this `doJailbreak` can be removed when that PR is released to hackage?

Also, we generally prefer Haskell-related PRs to go to the `haskell-updates` branch.

If you make these changes, I think this looks good to merge in!
