From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Sat, 23 Jan 2021 12:29:38 +0000
Message-ID: <110512.rc563147250@nixpkgs.nixlore.dev>
In-Reply-To: <110512.patch.688ebdc77dcc@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev> <110512.patch.688ebdc77dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#discussion_r563147250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/standard-library/default.nix b/pkgs/development/libraries/agda/standard-library/default.nix
> @@ -14,6 +14,9 @@ mkDerivation rec {
>    nativeBuildInputs = [ (ghcWithPackages (self : [ self.filemanip ])) ];
>    preConfigure = ''
>      runhaskell GenerateEverything.hs
> +    # We will only build/consider Everything.agda, in particular we don't want Everything*.agda
> +    # do be copied to the store.
> +    rm EverythingSafe.agda  EverythingSafeGuardedness.agda  EverythingSafeSizedTypes.agda

```suggestion
    rm EverythingSafe.agda EverythingSafeGuardedness.agda EverythingSafeSizedTypes.agda
```
