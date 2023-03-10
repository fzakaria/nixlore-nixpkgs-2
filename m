From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimage-run: Create desktop entry
Date: Fri, 10 Mar 2023 23:17:26 +0000
Message-ID: <209832.rc1132962150@nixpkgs.nixlore.dev>
In-Reply-To: <209832.rc1132954805@nixpkgs.nixlore.dev>
References: <209832@nixpkgs.nixlore.dev> <209832.rc1132954805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209832#discussion_r1132962150
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/appimage-run/test.nix b/pkgs/tools/package-management/appimage-run/test.nix
> @@ -11,21 +11,27 @@ let
> [...]
>      LANG=fr_FR appimage-run ${sample-appImage} --list foo.appImage
>      cp ${owdtest} owdtest.AppImage.gz
>      gunzip owdtest.AppImage.gz
>      appimage-run owdtest.AppImage
> +
> +    # Verify desktop entry
> +    XDG_DATA_DIRS="${appimage-run}/share"
> +    [[ "$(xdg-mime query default application/vnd.appimage)" == '${appimage-run.name}.desktop' ]]

I think the preference only comes in once there are more than one application for a MIME type. Otherwise the user would have the tedious job of assigning defaults to every single file type, even when there's an application already in place to handle it.
