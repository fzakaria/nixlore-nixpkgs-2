From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Wed, 25 May 2022 17:39:51 +0000
Message-ID: <120479.rc881944710@nixpkgs.nixlore.dev>
In-Reply-To: <120479.patch.81c384a4c02f@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.patch.81c384a4c02f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r881944710
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/manim/default.nix b/pkgs/applications/video/manim/default.nix
> @@ -1,64 +1,123 @@
> [...]
> -    do
> -      python3 manim.py example_scenes.py $scene -l
> -      tail -n 20 files/Tex/*.log  # Print potential LaTeX erorrs
> -      ${file}/bin/file videos/example_scenes/480p15/$scene.mp4 \
> -        | tee | grep -F "ISO Media, MP4 Base Media v1 [ISO 14496-12:2003]"
> -    done
> -  '';
> +  doCheck = true;

```suggestion
```
This is automatically set when using `buildPythonApplication`.
However please specify `checkPhase` or use `pytestCheckHook`.
