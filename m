From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrap-gapps-hook: don't add data directories of icon dependencies into XDG_DATA_DIRS
Date: Thu, 17 Mar 2022 09:11:02 +0000
Message-ID: <163623.rc828900066@nixpkgs.nixlore.dev>
In-Reply-To: <163623.patch.802c818d3f3a@nixpkgs.nixlore.dev>
References: <163623@nixpkgs.nixlore.dev> <163623.patch.802c818d3f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163623#discussion_r828900066
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/gnome.section.md b/doc/languages-frameworks/gnome.section.md
> @@ -42,7 +42,18 @@ Unlike other libraries mentioned in this section, GdkPixbuf only supports a sing
> [...]
> +In the rare case you need to use icons from dependencies (e.g. when an app forces an icon theme), you can use the following to pick them up:
> +
> +```nix
> +  buildInputs = [
> +    pantheon.elementary-icon-theme
> +  ];
> +  preFixup = ''
> +    gappsWrapperArgs+=(--prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS")

Looking at  #164555, it makes sense to add a comment to serve as a best practice example.

```suggestion
    gappsWrapperArgs+=(
      # The icon theme is hardcoded.
      --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS"
    )
```
