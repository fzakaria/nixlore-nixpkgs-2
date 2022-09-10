From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.vapoursynth: add a withPlugins to extend it
Date: Sat, 10 Sep 2022 18:55:35 +0000
Message-ID: <190660.rc967690061@nixpkgs.nixlore.dev>
In-Reply-To: <190660.patch.ddb2b156321f@nixpkgs.nixlore.dev>
References: <190660@nixpkgs.nixlore.dev> <190660.patch.ddb2b156321f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190660#discussion_r967690061
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vapoursynth/default.nix b/pkgs/development/python-modules/vapoursynth/default.nix
> @@ -19,6 +19,13 @@ buildPythonPackage {
>  
>    unittestFlagsArray = [ "-s" "$src/test" "-p" "'*test.py'" ];
>  
> +  passthru = {
> +    withPlugins = plugins:
> +      pythonPackages.vapoursynth.override {

```suggestion
      python.pkgs.vapoursynth.override {
```
