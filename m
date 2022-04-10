From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unigine-tropics: init at 1.3
Date: Sun, 10 Apr 2022 19:00:48 +0000
Message-ID: <167849.rc846827779@nixpkgs.nixlore.dev>
In-Reply-To: <167849.patch.e5ca3bbc0a21@nixpkgs.nixlore.dev>
References: <167849@nixpkgs.nixlore.dev> <167849.patch.e5ca3bbc0a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167849#discussion_r846827779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/unigine-tropics/default.nix b/pkgs/applications/graphics/unigine-tropics/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +      install -m 0755 $name/bin/libUnigine_x86.so $out/lib/unigine/tropics/bin
> +      install -m 0755 $name/bin/Tropics $out/lib/unigine/tropics/bin
> +      install -m 0755 $name/1024x768_windowed.sh $out/bin/Tropics
> +
> +      cp -R $name/data $out/lib/unigine/tropics
> +
> +      wrapProgram $out/bin/Tropics --prefix LD_LIBRARY_PATH : $libPath:$out/lib/unigine/tropics/bin --run "cd $out/lib/unigine/tropics"

```suggestion
      wrapProgram $out/bin/Tropics \
        --prefix LD_LIBRARY_PATH : $libPath:$out/lib/unigine/tropics/bin \
        --chdir $out/lib/unigine/tropics
```
