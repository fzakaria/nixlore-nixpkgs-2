From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hicolor-icon-theme: fix quoting shell variables in setup hook
Date: Sun, 27 Sep 2020 14:38:53 +0000
Message-ID: <98426.rc495579672@nixpkgs.nixlore.dev>
In-Reply-To: <98426.patch.fa5cb6b2a892@nixpkgs.nixlore.dev>
References: <98426@nixpkgs.nixlore.dev> <98426.patch.fa5cb6b2a892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98426#discussion_r495579672
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh b/pkgs/data/icons/hicolor-icon-theme/setup-hook.sh
> @@ -28,12 +28,12 @@ symlinkParentIconThemes() {
> [...]
> -            inheritance=$(sed -rne 's,^Inherits=(.*)$,\1,p' $theme)
> +            inheritance=$(sed -rne 's,^Inherits=(.*)$,\1,p' "$theme")
>              IFS=',' read -ra parent_themes <<< "$inheritance"
>              for parent_theme in "${parent_themes[@]}"; do
>                  parent_path=""
>                  if [ -e "$out/share/icons/$parent_theme" ]; then
> -                    parent_path="$(realpath $out/share/icons/$parent_theme)"
> +                    parent_path=$(realpath $out/share/icons/"$parent_theme")

There might be cases where where the parent_path will break (IIRC, if the variable contains a new line), so if we want to be shellcheck precise we probably need something like this:

```suggestion
                    parent_path="$(realpath "$out/share/icons/$parent_theme")"
```
