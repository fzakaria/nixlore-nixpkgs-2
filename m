From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] copyDesktopItems: add new setup-hook
Date: Sun, 29 Nov 2020 06:19:59 +0000
Message-ID: <105151.rc532162318@nixpkgs.nixlore.dev>
In-Reply-To: <105151.rc531649188@nixpkgs.nixlore.dev>
References: <105151@nixpkgs.nixlore.dev> <105151.rc531649188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105151#discussion_r532162318
X-GitHub-Login: Ericson2314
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

Use `[[` .. `]]` it's better behaved. And when in doubt see what shellcheck says hehe (though I think it will instruct on both).
