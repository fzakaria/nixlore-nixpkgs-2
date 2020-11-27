From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] copyDesktopItems: add new setup-hook
Date: Fri, 27 Nov 2020 15:01:16 +0000
Message-ID: <105151.rc531649188@nixpkgs.nixlore.dev>
In-Reply-To: <105151.patch.50f54c5ca752@nixpkgs.nixlore.dev>
References: <105151@nixpkgs.nixlore.dev> <105151.patch.50f54c5ca752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105151#discussion_r531649188
X-GitHub-Login: SuperSandro2000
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

```suggestion
    [[ ${dontCopyDesktopItems-} == 1 ]] && return
```
Normally in bash I would write the following but this looks more like sh or dash but you told shellcheck it is bash. I am a bit confused. Would you mind clearing this up?
