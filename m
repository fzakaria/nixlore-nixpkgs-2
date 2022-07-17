From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector-hashtables,hspec_2_7_10: fix dependency versions
Date: Sun, 17 Jul 2022 10:09:13 +0000
Message-ID: <181480.rc922807800@nixpkgs.nixlore.dev>
In-Reply-To: <181480.patch.a1720ee188e8@nixpkgs.nixlore.dev>
References: <181480@nixpkgs.nixlore.dev> <181480.patch.a1720ee188e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181480#discussion_r922807800
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1664,6 +1664,12 @@ self: super: {
>      hspec-meta = self.hspec-meta_2_9_3;
>    };
>  
> +  # Point hspec 2.7.10 to correct dependencies
> +  hspec_2_7_10 = super.hspec_2_7_10.override {
> +    hspec-discover = self.hspec-discover_2_7_10;
> +    hspec-core = self.hspec-core_2_7_10;
> +  };

Add `doDistribute`, so Hydra checks the build.

```suggestion
  hspec_2_7_10 = doDistribute (super.hspec_2_7_10.override {
    hspec-discover = self.hspec-discover_2_7_10;
    hspec-core = self.hspec-core_2_7_10;
  });
```
