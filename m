From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] make{,Binary}Wrapper: some cleanups
Date: Tue, 10 May 2022 18:36:23 +0000
Message-ID: <172366.rc869567267@nixpkgs.nixlore.dev>
In-Reply-To: <172366.patch.3c77d361b5e8@nixpkgs.nixlore.dev>
References: <172366@nixpkgs.nixlore.dev> <172366.patch.3c77d361b5e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172366#discussion_r869567267
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -102,7 +102,7 @@ in stdenv.mkDerivation rec {
>      autoPatchelfHook
>      maven
>      makeWrapper
> -    (wrapGAppsHook.override { makeBinaryWrapper = makeWrapper; })
> +    (wrapGAppsHook.override { inherit makeWrapper; })

```suggestion
    wrapGAppsHook
```
Just replace makeWrapper with makeShellWrapper in installPhase.
