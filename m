From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets: fix pygobject issues
Date: Wed, 03 Aug 2022 15:39:46 +0000
Message-ID: <184871.rc936817820@nixpkgs.nixlore.dev>
In-Reply-To: <184871.rc936285487@nixpkgs.nixlore.dev>
References: <184871@nixpkgs.nixlore.dev> <184871.rc936285487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184871#discussion_r936817820
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -63,6 +63,10 @@ python3Packages.buildPythonApplication rec {
>      unidecode
>    ] ++ (concatMap (p: p.propagatedBuildInputs) (attrValues enabledPlugins));
>  
> +  propagatedNativeBuildInputs = [

> But I don't think beets is ever used as a library so I'm uncertain whether it actually needs to be propagated by either

IIRC that beets is used as a dependency for building it's plugins, but few if any plugins require `gstreamer` related features. I think we should use `nativeBuildInputs` with a comment:

```suggestion
  # see: https://github.com/NixOS/nixpkgs/issues/56943#issuecomment-1131643663
  nativeBuildInputs = [
```
