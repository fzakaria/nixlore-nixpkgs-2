From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: fix firefox
Date: Fri, 17 Feb 2023 13:03:26 +0000
Message-ID: <197899.rc1109779381@nixpkgs.nixlore.dev>
In-Reply-To: <197899.patch.7a2a84f74a48@nixpkgs.nixlore.dev>
References: <197899@nixpkgs.nixlore.dev> <197899.patch.7a2a84f74a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197899#discussion_r1109779381
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -125,9 +159,29 @@ let
> [...]
> +
> +    interpreter="$(patchelf --print-interpreter "$binary")"
> +    rpath="$(patchelf --print-rpath "$binary")"
> +
> +    find $firefoxoutdir/ -executable -type f | while read i; do
> +      chmod u+w "$i"
> +      [[ $i == *.so ]] || patchelf --set-interpreter "$interpreter" "$i"
> +      patchelf --set-rpath "$rpath" "$i"

```suggestion
    find $firefoxoutdir/ -executable -type f | while read file; do
      chmod u+w "$file"
      [[ $file == *.so ]] || patchelf --set-interpreter "$(patchelf --print-interpreter "$binary")" "$file"
      patchelf --set-rpath "$(patchelf --print-rpath "$binary")" "$file"
```
