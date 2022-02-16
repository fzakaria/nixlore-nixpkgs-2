From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sketchybar: init at 2.4.3
Date: Wed, 16 Feb 2022 16:20:34 +0000
Message-ID: <158754.rc808188336@nixpkgs.nixlore.dev>
In-Reply-To: <158754.patch.030962a9c08b@nixpkgs.nixlore.dev>
References: <158754@nixpkgs.nixlore.dev> <158754.patch.030962a9c08b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158754#discussion_r808188336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sketchybar/default.nix b/pkgs/os-specific/darwin/sketchybar/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i -e '/^#include <malloc\/_malloc.h>/d' src/*.[ch] src/*/*.[ch]
> +  '';
> +
> +  buildPhase = ''
> +    make ${target}
> +  '';

```suggestion
  makeFlags = [
    target
  ];
```
We do not want to overwrite the default flags.
