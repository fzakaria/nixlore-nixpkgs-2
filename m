From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: fix build
Date: Thu, 03 Mar 2022 19:15:42 +0000
Message-ID: <160417.rc818987244@nixpkgs.nixlore.dev>
In-Reply-To: <160417.patch.829ef15879a2@nixpkgs.nixlore.dev>
References: <160417@nixpkgs.nixlore.dev> <160417.patch.829ef15879a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160417#discussion_r818987244
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/iterm2/default.nix b/pkgs/applications/terminal-emulators/iterm2/default.nix
> @@ -1,48 +1,41 @@
> [...]
> -     (deny file-read* file-write* process-exec mach-lookup (subpath "/usr/local") (with no-log))
> +    runHook preInstall
> +    APP_DIR="$out/Applications/iTerm2.app"
> +    mkdir -p "$APP_DIR"
> +    cp -r . "$APP_DIR"
> +    mkdir -p "$out/bin"
> +    cat << EOF > "$out/bin/iterm2"
> +    open -n "$APP_DIR" --args "$@"

```suggestion
    #!${stdenvNoCC.shell}
    open -na "$APP_DIR" --args "$@"
```
