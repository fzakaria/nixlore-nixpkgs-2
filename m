From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: 0.8.0 -> 0.9.0
Date: Tue, 02 Feb 2021 17:40:02 +0000
Message-ID: <111603.rc568800671@nixpkgs.nixlore.dev>
In-Reply-To: <111603.patch.e1b3a3e0e433@nixpkgs.nixlore.dev>
References: <111603@nixpkgs.nixlore.dev> <111603.patch.e1b3a3e0e433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111603#discussion_r568800671
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -1037,8 +1037,8 @@ default-package-overrides:
>    - haskell-gi-overloading ==1.0
>    - haskell-import-graph ==1.0.4
>    - haskell-lexer ==1.1
> -  - haskell-lsp ==0.22.0.0
> -  - haskell-lsp-types ==0.22.0.0
> +  - haskell-lsp ==0.23.0.0

This part of the file is created by an update script which takes the latest version from stackage. Changes here will be overwritten the next time the script is run and therefor are a no-go.

If the newest hackage version of a package works we can use that one, i.e. `super.haskell-lsp-0_24_0_0` if that version doesn‘t work we need to add a version that works to the `extra-packages` list down where you just removed ghcide and apply-refact.
