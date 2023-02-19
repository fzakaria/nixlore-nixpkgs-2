From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_gmic,gmic-qt:_3.2.0_=E2=86=92_3.2.1,_mark_the_l?= =?utf-8?q?atter_as_broken?=
Date: Sun, 19 Feb 2023 21:52:07 +0000
Message-ID: <217187.rc1111328192@nixpkgs.nixlore.dev>
In-Reply-To: <217187.patch.63e4a922175a@nixpkgs.nixlore.dev>
References: <217187@nixpkgs.nixlore.dev> <217187.patch.63e4a922175a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217187#discussion_r1111328192
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/gmic-qt/default.nix b/pkgs/tools/graphics/gmic-qt/default.nix
> @@ -97,7 +99,17 @@ mkDerivation rec {
>      wrapQtApp "$out/${gimp.targetPluginDir}/gmic_gimp_qt/gmic_gimp_qt"
>    '';
>  
> +  passthru = {
> +    tests = {
> +      gimp-plugin = gimpPlugins.gmic-qt;

```suggestion
      gimp-plugin = gimpPlugins.gmic;
```

I'm pretty sure it's just `gimpPlugins.gmic`, right?
