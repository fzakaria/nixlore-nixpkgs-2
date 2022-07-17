From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector-hashtables,hspec_2_7_10: fix dependency versions
Date: Sun, 17 Jul 2022 10:15:43 +0000
Message-ID: <181480.rc922808544@nixpkgs.nixlore.dev>
In-Reply-To: <181480.patch.a1720ee188e8@nixpkgs.nixlore.dev>
References: <181480@nixpkgs.nixlore.dev> <181480.patch.a1720ee188e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181480#discussion_r922808544
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2572,6 +2578,11 @@ self: super: {
>      lsp = self.lsp_1_5_0_0;
>    };
>  
> +  vector-hashtables = unmarkBroken (super.vector-hashtables.override {
> +    hspec = self.hspec_2_7_10;
> +    hspec-discover = self.hspec-discover_2_7_10;
> +  });

The better solution is to use the default `hspec` version we use and relaxing the version bound which turns out to be unnecessary in this case:

```suggestion
  # Too strict bounds on hspec
  # https://github.com/klapaucius/vector-hashtables/issues/11
  vector-hashtables = doJailbreak super.vector-hashtables;
```
