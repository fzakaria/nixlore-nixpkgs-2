From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `haskellPackages.aeson_2_2_0_0`: fix build
Date: Sun, 10 Sep 2023 10:20:02 +0000
Message-ID: <254189.rc1320740769@nixpkgs.nixlore.dev>
In-Reply-To: <254189.rc1320525531@nixpkgs.nixlore.dev>
References: <254189@nixpkgs.nixlore.dev> <254189.rc1320525531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254189#discussion_r1320740769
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

> However, I am also interested in specifically fixing the aeson_2_2_0_0 package, regardless of Spago.

In that case, maybe using an `.overrideScope` on `aeson_2_2_0_0` for `th-abstraction_0_5_0_0` would be the simplest solution.
