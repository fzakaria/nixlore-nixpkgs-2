From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.digits: unbreak
Date: Tue, 01 Mar 2022 16:46:12 +0000
Message-ID: <162269.rc816952956@nixpkgs.nixlore.dev>
In-Reply-To: <162269.patch.d9ef2dfa0274@nixpkgs.nixlore.dev>
References: <162269@nixpkgs.nixlore.dev> <162269.patch.d9ef2dfa0274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162269#discussion_r816952956
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2318,4 +2318,9 @@ self: super: {
>    # Too strict bounds on chell: https://github.com/fpco/haskell-filesystem/issues/24
>    system-fileio = doJailbreak super.system-fileio;
>  
> +  # 2022-02-28: Unmaintained. Distribution.Simple must have changed since 2016
> +  digits = appendPatches [
> +    ./patches/digits-fix-162266.patch
> +  ] super.digits;

Inspiration for a simpler fix can be taken from `csv` and we could do something like:

```
  # Upstream ships a broken Setup.hs
  digits = overrideCabal (drv: { prePatch = "rm Setup.hs"; }) super.digits;
```

If `Setup.hs` is missing, `generic-builder.nix` creates a default one which should be enough to build the package here. This would also allow us to drop the patch.
