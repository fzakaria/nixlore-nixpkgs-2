From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimage-run: Create desktop entry
Date: Sun, 12 Mar 2023 13:43:24 +0000
Message-ID: <209832.rc1133258257@nixpkgs.nixlore.dev>
In-Reply-To: <209832.rc1132954805@nixpkgs.nixlore.dev>
References: <209832@nixpkgs.nixlore.dev> <209832.rc1132954805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209832#discussion_r1133258257
X-GitHub-Login: symphorien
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

it's inside of the sandbox, in a test, so the preferences of the user are irrelevant
