From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iterm2: fix build
Date: Sun, 27 Feb 2022 18:00:52 +0000
Message-ID: <160417.rc815472255@nixpkgs.nixlore.dev>
In-Reply-To: <160417.rc810639746@nixpkgs.nixlore.dev>
References: <160417@nixpkgs.nixlore.dev> <160417.rc810639746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160417#discussion_r815472255
X-GitHub-Login: steinybot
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

The problem with `makeWrapper` is that it doesn't have an icon.

I used a script with `open -n` which is how the [IntelliJ IDEA launch script](https://www.jetbrains.com/help/idea/working-with-the-ide-features-from-command-line.html) does it. I'm guessing putting in the path rather than just the name is the correct thing to do WRT Nix. I tried using `writeShellScript` but I couldn't figure out how to get the path in there so did it manually.
