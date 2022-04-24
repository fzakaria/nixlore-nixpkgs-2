From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.sensei: mark unbroken, override
Date: Sun, 24 Apr 2022 02:47:26 +0000
Message-ID: <170027.rc857057347@nixpkgs.nixlore.dev>
In-Reply-To: <170027.patch.5724dddf1745@nixpkgs.nixlore.dev>
References: <170027@nixpkgs.nixlore.dev> <170027.patch.5724dddf1745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170027#discussion_r857057347
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -851,6 +851,27 @@ self: super: {
> [...]
> +      inherit hspec hspec-core;
> +    };
> +  in overrideCabal (drv: {
> +    testHaskellDepends = drv.testHaskellDepends or [] ++ [ hspec-meta ];
> +    executableSystemDepends = drv.executableSystemDepends or [] ++ [ pkgs.git ];
> +  }) (super.sensei.override {
> +    inherit hspec hspec-discover hspec-wai;
> +  });

You can write this a tad bit simpler with `overrideScope`.

```suggestion
  sensei = overrideCabal (drv: {                                                                                                                                                              
    testHaskellDepends = drv.testHaskellDepends or [] ++ [ self.hspec-meta_2_9_3 ];                                                                                                           
    testSystemDepends = drv.testSystemDepends or [] ++ [ pkgs.git ];                                                                                                                          
  }) (super.sensei.overrideScope (self: super: {                                                                                                                                              
    hspec-meta = self.hspec-meta_2_9_3;                                                                                                                                                       
    hspec = self.hspec_2_9_7;                                                                                                                                                                 
    hspec-core = dontCheck self.hspec-core_2_9_7;                                                                                                                                             
    hspec-discover = self.hspec-discover_2_9_7;                                                                                                                                               
  }));       
```
