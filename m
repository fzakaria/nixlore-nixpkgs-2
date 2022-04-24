From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.sensei: mark unbroken, override
Date: Sun, 24 Apr 2022 01:43:08 +0000
Message-ID: <170027.rc857052813@nixpkgs.nixlore.dev>
In-Reply-To: <170027.patch.5724dddf1745@nixpkgs.nixlore.dev>
References: <170027@nixpkgs.nixlore.dev> <170027.patch.5724dddf1745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170027#discussion_r857052813
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -851,6 +851,27 @@ self: super: {
> [...]
> +    };
> +    hspec-meta = self.hspec-meta_2_9_3;
> +    hspec-wai = self.hspec-wai.override {
> +      inherit hspec hspec-core;
> +    };
> +  in overrideCabal (drv: {
> +    testHaskellDepends = drv.testHaskellDepends or [] ++ [ hspec-meta ];
> +    executableSystemDepends = drv.executableSystemDepends or [] ++ [ pkgs.git ];

I think this should probably be `testSystemDepends`, since `git` is needed when running tests, right?  (If `git` also needs to be available at runtime, then you'll likely need something like `wrapProgram`.  Or just rely on users having `git` in their `PATH`.)
