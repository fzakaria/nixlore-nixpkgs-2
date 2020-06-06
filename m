From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages.c2hsc: apply patchto find gcc
Date: Sat, 06 Jun 2020 13:35:24 +0000
Message-ID: <89488.rc436269610@nixpkgs.nixlore.dev>
In-Reply-To: <89488.rc436266675@nixpkgs.nixlore.dev>
References: <89488@nixpkgs.nixlore.dev> <89488.rc436266675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89488#discussion_r436269610
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -26,6 +26,12 @@ self: super: {
>    # successfully with recent versions of the compiler).
>    bin-package-db = null;
>  
> +  # waiting for release: https://github.com/jwiegley/c2hsc/issues/41
> +  c2hsc = appendPatch super.c2hsc (pkgs.fetchpatch {
> +    url = "https://github.com/jwiegley/c2hsc/commit/490ecab202e0de7fc995eedf744ad3cb408b53cc.patch";
> +    sha256 = "0z0x6jsf7jz32kmjxp077h0ca98hwjyx16kpk9660id7ikmbcz91";

not sure what's wrong `nix-build -A haskellPackages.c2hsc --arg config '{allowBroken=true;}' --check` builds corerclty plus
```
nix-prefetch-url https://github.com/jwiegley/c2hsc/commit/490ecab202e0de7fc995eedf744ad3cb408b53cc.patch                                                                           ~/nixpkgs3
path is '/nix/store/d2n0i5i9132pw5ijvg9lirxvnw17y5i7-490ecab202e0de7fc995eedf744ad3cb408b53cc.patch'
0z0x6jsf7jz32kmjxp077h0ca98hwjyx16kpk9660id7ikmbcz91
```
