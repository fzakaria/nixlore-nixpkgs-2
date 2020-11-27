From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] copyDesktopItems: add new setup-hook
Date: Fri, 27 Nov 2020 15:20:40 +0000
Message-ID: <105151.rc531658434@nixpkgs.nixlore.dev>
In-Reply-To: <105151.rc531649188@nixpkgs.nixlore.dev>
References: <105151@nixpkgs.nixlore.dev> <105151.rc531649188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105151#discussion_r531658434
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/copy-desktop-items.sh b/pkgs/build-support/setup-hooks/copy-desktop-items.sh
> @@ -0,0 +1,42 @@
> [...]
> +# This hook will copy files which are either given by full path
> +# or all '*.desktop' files placed inside the 'share/applications'
> +# folder of each `desktopItems` argument.
> +
> +postInstallHooks+=(copyDesktopItems)
> +
> +copyDesktopItems() {
> +    if [ "${dontCopyDesktopItems-}" = 1 ]; then return; fi

I took this syntax directly from another hook. There are many which use the same style, so I copied it:

https://github.com/NixOS/nixpkgs/blob/05d408e639f03be0c5db6e5c0d6621081f7106f2/pkgs/build-support/setup-hooks/move-lib64.sh#L11
https://github.com/NixOS/nixpkgs/blob/05d408e639f03be0c5db6e5c0d6621081f7106f2/pkgs/build-support/setup-hooks/move-sbin.sh#L8
https://github.com/NixOS/nixpkgs/blob/05d408e639f03be0c5db6e5c0d6621081f7106f2/pkgs/build-support/setup-hooks/update-autotools-gnu-config-scripts.sh#L4

I'm currently unaware if there is any policy about the hook sh/bash syntax, so I tried to stick with the existing hook style.
