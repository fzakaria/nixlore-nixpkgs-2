From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unbreak haskellPackages.dhall-nix
Date: Wed, 26 Aug 2020 00:12:44 +0000
Message-ID: <96093.rc476900997@nixpkgs.nixlore.dev>
In-Reply-To: <96093.rc476108369@nixpkgs.nixlore.dev>
References: <96093@nixpkgs.nixlore.dev> <96093.rc476108369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96093#discussion_r476900997
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -920,7 +920,14 @@ self: super: {
> [...]
> -  dhall-nix = generateOptparseApplicativeCompletion "dhall-to-nix" (super.dhall-nix);
> +  dhall-nix = generateOptparseApplicativeCompletion "dhall-to-nix" (
> +    super.dhall-nix.override {
> +      dhall = super.dhall_1_34_0.override {
> +        repline = self.repline_0_4_0_0.override {
> +          haskeline = self.haskeline_0_8_0_0;
> +        };
> +      };

Ok, done.
