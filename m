From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.d-bus: Fix for GHC 8.10.1+
Date: Thu, 23 Sep 2021 18:23:18 +0000
Message-ID: <138937.rc715047457@nixpkgs.nixlore.dev>
In-Reply-To: <138937.patch.2a194d990f76@nixpkgs.nixlore.dev>
References: <138937@nixpkgs.nixlore.dev> <138937.patch.2a194d990f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138937#discussion_r715047457
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -612,6 +612,24 @@ self: super: {
>      '';
>    });
>  
> +  d-bus = let
> +    # The latest stack release is missing necessary patches for recent compilers
> +    # https://github.com/Philonous/d-bus/issues/24
> +    newer = overrideSrc super.d-bus {

Please mark that this version is picked from git.

```suggestion
    newer = overrideSrc super.d-bus {
      version = "unstable-2021-01-08";
```
