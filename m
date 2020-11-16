From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] haskellPackages.taffybar: overrides to fix build
Date: Mon, 16 Nov 2020 02:34:11 +0000
Message-ID: <103898.rc523865164@nixpkgs.nixlore.dev>
In-Reply-To: <103898.rc523757499@nixpkgs.nixlore.dev>
References: <103898@nixpkgs.nixlore.dev> <103898.rc523757499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103898#discussion_r523865164
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1470,6 +1470,45 @@ self: super: {
> [...]
> +    # Fix for BoxedObject Change in haskell-gi 0.24
> +    # https://github.com/taffybar/gi-cairo-render/pull/1
> +    src = pkgs.fetchFromGitHub {
> +      owner = "thestr4ng3r";
> +      repo = "gi-cairo-render";
> +      rev = "8727c43cdf91aeedffc9cb4c5575f56660a86399";
> +      sha256 = "16kqh2ck0dad1l4m6q9xs5jqj9q0vgpqrzb2dc90jk8xwslmmhxd";
> +    };

I tried changing it to add the patch fetched from the PR, but the patch doesn't apply cleanly. However when digging around I noticed that master branch of the [taffybar/gi-cairo-render](https://github.com/taffybar/gi-cairo-render) fork contains the patch, and it builds too. I hope this is OK @cdepillabout .
