From: "hypevhs" <hypevhs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.sensei: mark unbroken, override
Date: Sun, 24 Apr 2022 18:01:15 +0000
Message-ID: <170027.rc857159897@nixpkgs.nixlore.dev>
In-Reply-To: <170027.rc857052813@nixpkgs.nixlore.dev>
References: <170027@nixpkgs.nixlore.dev> <170027.rc857052813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170027#discussion_r857159897
X-GitHub-Login: hypevhs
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

`git` is required on the `PATH` both when running the tests and the binary. It will crash otherwise. I agree though, I'll move it to just a test dependency, then rely on users at runtime.

I believe `testToolDepends` would work better here since we're not *linking* with `git`, we just need it on the `PATH`.
