From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hadolint: fix build by disabling static linking
Date: Tue, 16 Feb 2021 12:02:36 +0000
Message-ID: <113287.rc576771403@nixpkgs.nixlore.dev>
In-Reply-To: <113287.patch.2d33a57799bb@nixpkgs.nixlore.dev>
References: <113287@nixpkgs.nixlore.dev> <113287.patch.2d33a57799bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113287#discussion_r576771403
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -808,4 +808,6 @@ self: super: builtins.intersectAttrs super {
>  
>    # tests depend on a specific version of solc
>    hevm = dontCheck (doJailbreak super.hevm);
> +
> +  hadolint = disableCabalFlag super.hadolint "static";

```suggestion
  # hadolint enables static linking by default in the cabal file, so we have to explicitly disable it.
  # https://github.com/hadolint/hadolint/commit/e1305042c62d52c2af4d77cdce5d62f6a0a3ce7b
  hadolint = disableCabalFlag super.hadolint "static";
```
