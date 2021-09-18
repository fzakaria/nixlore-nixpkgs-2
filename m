From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc901.haskell-language-server: Fix build
Date: Sat, 18 Sep 2021 01:04:52 +0000
Message-ID: <138271.rc711416524@nixpkgs.nixlore.dev>
In-Reply-To: <138271.rc711107249@nixpkgs.nixlore.dev>
References: <138271@nixpkgs.nixlore.dev> <138271.rc711107249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138271#discussion_r711416524
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.0.x.nix
> @@ -104,14 +104,69 @@ self: super: {
> [...]
> +        repo = "th-extras";
> +        rev = "0d050b24ec5ef37c825b6f28ebd46787191e2a2d";
> +        sha256 = "045f36yagrigrggvyb96zqmw8y42qjsllhhx2h20q25sk5h44xsd";
> +      };
> +      libraryHaskellDepends = old.libraryHaskellDepends ++ [self.th-abstraction];
> +    });
> +
> +  dependent-sum-template = dontCheck (appendPatch super.dependent-sum-template

I think for the patch we don‘t need asserts. And for th-extras there is already a release request in the linked PR. Will do the rest.
