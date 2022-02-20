From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: fix build
Date: Sun, 20 Feb 2022 15:09:18 +0000
Message-ID: <160417.rc810639996@nixpkgs.nixlore.dev>
In-Reply-To: <160417.rc810639746@nixpkgs.nixlore.dev>
References: <160417@nixpkgs.nixlore.dev> <160417.rc810639746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160417#discussion_r810639996
X-GitHub-Login: tricktron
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

Adds `preInstall` and `postInstall` [hooks](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md) and adds a wrapper for the iterm binary so that you can start iterm2 from another terminal.
