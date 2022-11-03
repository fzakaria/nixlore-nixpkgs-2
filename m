From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 5.12.1 -> 5.15.0
Date: Thu, 03 Nov 2022 00:24:32 +0000
Message-ID: <196410.rc1012402061@nixpkgs.nixlore.dev>
In-Reply-To: <196410.patch.2a212e1dfd8d@nixpkgs.nixlore.dev>
References: <196410@nixpkgs.nixlore.dev> <196410.patch.2a212e1dfd8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196410#discussion_r1012402061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ulauncher/default.nix b/pkgs/applications/misc/ulauncher/default.nix
> @@ -108,6 +109,8 @@ python3Packages.buildPythonApplication rec {
>      makeWrapperArgs+=(
>       "''${gappsWrapperArgs[@]}"
>       --prefix PATH : "${lib.makeBinPath [ wmctrl ]}"
> +     --prefix LD_LIBRARY_PATH : "${libX11.out}/lib"

```suggestion
     --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libX11 ]}"
```
