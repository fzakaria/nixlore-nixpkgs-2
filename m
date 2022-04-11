From: "barinov274" <barinov274@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unigine-tropics: init at 1.3
Date: Mon, 11 Apr 2022 05:40:03 +0000
Message-ID: <167849.rc846961635@nixpkgs.nixlore.dev>
In-Reply-To: <167849.rc846827779@nixpkgs.nixlore.dev>
References: <167849@nixpkgs.nixlore.dev> <167849.rc846827779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167849#discussion_r846961635
X-GitHub-Login: barinov274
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

Builder called die: makeWrapper doesn't understand the arg --chdir
There is no argument chdir for makeWrapper or wrapProgram 
https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/make-wrapper.sh
