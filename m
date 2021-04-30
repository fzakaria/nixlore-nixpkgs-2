From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pam: fix build
Date: Fri, 30 Apr 2021 21:06:32 +0000
Message-ID: <121049.rc624205851@nixpkgs.nixlore.dev>
In-Reply-To: <121049.patch.73c99b9eb54e@nixpkgs.nixlore.dev>
References: <121049@nixpkgs.nixlore.dev> <121049.patch.73c99b9eb54e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121049#discussion_r624205851
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1790,4 +1790,7 @@ self: super: {
>      excludes = ["test/buildtest"];
>    });
>  
> +  # To fix build errors, use `linux-pam` for the `pam` dependency.
> +  pam = super.pam.override { pam = pkgs.linux-pam; };

```suggestion
  # workaround for https://github.com/peti/distribution-nixpkgs/issues/9
  pam = super.pam.override { inherit (pkgs) pam; };
```
