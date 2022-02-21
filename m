From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: fix build
Date: Mon, 21 Feb 2022 02:48:11 +0000
Message-ID: <160417.rc810743021@nixpkgs.nixlore.dev>
In-Reply-To: <160417.rc810639746@nixpkgs.nixlore.dev>
References: <160417@nixpkgs.nixlore.dev> <160417.rc810639746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160417#discussion_r810743021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/iterm2/default.nix b/pkgs/applications/terminal-emulators/iterm2/default.nix
> @@ -1,48 +1,35 @@
> [...]
>  
> -  sandboxProfile = ''
> -     (allow file-read* file-write* process-exec mach-lookup)
> -     ; block homebrew dependencies
> -     (deny file-read* file-write* process-exec mach-lookup (subpath "/usr/local") (with no-log))
> +  installPhase = ''
> +    mkdir -p "$out/Applications/iTerm.app"
> +    cp -r Contents "$out/Applications/iTerm.app/Contents"

We should add a comment with that information.
