From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpuvis: init at 20210220
Date: Sat, 20 Feb 2021 05:12:25 +0000
Message-ID: <113718.rc579597743@nixpkgs.nixlore.dev>
In-Reply-To: <113718.patch.4bfacbc81391@nixpkgs.nixlore.dev>
References: <113718@nixpkgs.nixlore.dev> <113718.patch.4bfacbc81391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113718#discussion_r579597743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/gpuvis/default.nix b/pkgs/development/tools/misc/gpuvis/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    # python2 is wrongly added in the meson file, upstream PR: https://github.com/mikesart/gpuvis/pull/62
> +    ./0001-meson-remove-python2.patch
> +  ];
> +
> +  # patch dlopen path for gtk3
> +  postPatch = ''
> +    substituteInPlace src/hook_gtk3.h \
> +      --replace "libgtk-3.so" "${gtk3}/lib/libgtk-3.so"

```suggestion
      --replace "libgtk-3.so" "${lib.getLib gtk3}/lib/libgtk-3.so"
```
