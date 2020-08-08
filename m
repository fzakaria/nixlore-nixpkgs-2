From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterhorn: fix build
Date: Sat, 08 Aug 2020 04:52:46 +0000
Message-ID: <92618.rc467362132@nixpkgs.nixlore.dev>
In-Reply-To: <92618.rc451237255@nixpkgs.nixlore.dev>
References: <92618@nixpkgs.nixlore.dev> <92618.rc451237255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92618#discussion_r467362132
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -930,6 +930,9 @@ self: super: {
>    cabal2nix = generateOptparseApplicativeCompletion "cabal2nix" super.cabal2nix;
>    stack = generateOptparseApplicativeCompletion "stack" super.stack;
>  
> +  # matterhorn needs this
> +  Unique = doJailbreak super.Unique;

@Kiwi Yes, if a new version with fixed version bounds is uploaded to Hackage, then we won't have to jailbreak here in nixpkgs.
