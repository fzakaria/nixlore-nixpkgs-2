From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entangle: init at 3.0
Date: Sun, 31 Oct 2021 21:19:41 +0000
Message-ID: <142887.rc739877554@nixpkgs.nixlore.dev>
In-Reply-To: <142887.patch.78709f61dad7@nixpkgs.nixlore.dev>
References: <142887@nixpkgs.nixlore.dev> <142887.patch.78709f61dad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142887#discussion_r739877554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/entangle/default.nix b/pkgs/applications/video/entangle/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  # Disable building of doc/reference since it requires network connection to render XML to HTML
> +  # Patch build script shebangs
> +  postPatch = ''
> +    sed -i "/subdir('reference')/d" "docs/meson.build"
> +    patchShebangs --build "build-aux"
> +    patchShebangs --build "meson_post_install.py"
> +    sed -i "/print('Update icon cache...')/d" "meson_post_install.py"
> +    sed -i "/gtk-update-icon-cache/d" "meson_post_install.py"

```suggestion
    sed -i meson_post_install.py \
      -e "/print('Update icon cache...')/d" \
      -e "/gtk-update-icon-cache/d"
```
