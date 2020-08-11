From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matterhorn: fix build
Date: Tue, 11 Aug 2020 04:08:12 +0000
Message-ID: <92618.rc468314665@nixpkgs.nixlore.dev>
In-Reply-To: <92618.rc451237255@nixpkgs.nixlore.dev>
References: <92618@nixpkgs.nixlore.dev> <92618.rc451237255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92618#discussion_r468314665
X-GitHub-Login: Kiwi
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

success!
```
04:05:37 [kiwi@mvp-nixos nixpkgs]$ nix-build --no-out-link -A haskellPackages.Unique --arg config '{ allowBroken = true; }'
/nix/store/i7gsk67a9a4942vjzizkdrs9mjj70ckk-Unique-0.4.7.8
```
so it builds now on
```
commit bb8c74439a0e9aca68fee4434b3c5565e2a2a46a (HEAD -> haskell-updates, origin/haskell-updates)
Author: Peter Simons <simons@cryp.to>
Date:   Tue Aug 11 02:30:28 2020 +0200
````
but is still marked broken. should I change this pr to only remove that it's broken? and fix the rebase...
