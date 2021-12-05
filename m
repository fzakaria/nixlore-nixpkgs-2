From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sun, 05 Dec 2021 04:59:26 +0000
Message-ID: <136107.rc762510879@nixpkgs.nixlore.dev>
In-Reply-To: <136107.patch.5878ee7ef67e@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev> <136107.patch.5878ee7ef67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#discussion_r762510879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
> @@ -354,4 +408,63 @@ stdenv.mkDerivation {
> [...]
> +  NIX_LDFLAGS = " -lc++ -lc++abi";
> +});
> +# The postInstall and postFixup don't seem to work
> +# for the static build and considering the build time
> +# it's just easier to separate the build from the fixup
> +# and do/tweak it in a second/final stage.
> +in if (!stdenv.hostPlatform.isStatic) then stage1 else (stdenv.mkDerivation {
> +  pname = "qtbase-final";

```suggestion
  pname = "qtbase";
```
It would be nicer to name the stages differently as this might break other things.
