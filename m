From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `haskellPackages.aeson_2_2_0_0`: fix build
Date: Sat, 09 Sep 2023 09:31:34 +0000
Message-ID: <254189.rc1320525531@nixpkgs.nixlore.dev>
In-Reply-To: <254189@nixpkgs.nixlore.dev>
References: <254189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254189#discussion_r1320525531
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1229,6 +1229,26 @@ self: super: {
> [...]
> +
> +  th-expand-syns = super.th-expand-syns.override {
> +    th-abstraction = self.th-abstraction_0_5_0_0;
> +  };
> +
> +  bifunctors = super.bifunctors.override {
> +    th-abstraction = self.th-abstraction_0_5_0_0;
> +  };

Since things like `generic-deriving`, `th-lift`, etc already compile using the current version of `th-abstraction`, we shouldn't override the `th-abstraction` version in all of these packages (since that will make them incompatible with any packages _not_ overriding the `th-abstraction` version).

If I understand correctly, your goal with this is to get `spago` compiling correctly, right?

In that case, it would probably be better to throw `th-abstraction` into the `.overrideScope` for `spago` in `pkgs/development/haskell-modules/configuration-nix.nix`.  That way, these changes would only affect spago (and not the rest of the package set).

Also, can you make sure your commit message and PR title matches the format specified in https://github.com/NixOS/nixpkgs/blob/9108a20782535741433c304f6a4376cb8b364b89/CONTRIBUTING.md#commit-conventions?
