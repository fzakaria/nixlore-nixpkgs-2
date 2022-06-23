From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Accept only one argument
Date: Thu, 23 Jun 2022 17:28:30 +0000
Message-ID: <176456.rc905289593@nixpkgs.nixlore.dev>
In-Reply-To: <176456.rc891863929@nixpkgs.nixlore.dev>
References: <176456@nixpkgs.nixlore.dev> <176456.rc891863929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176456#discussion_r905289593
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -49,6 +49,7 @@ while [ "$#" -gt 0 ]; do
>          ;;
>        switch|boot|test|build|edit|dry-build|dry-run|dry-activate|build-vm|build-vm-with-bootloader)
>          if [ "$i" = dry-run ]; then i=dry-build; fi
> +        if [ -n "$action" ]; then showSyntax; fi

This explanation would be better made in a comment in the code itself, rather than a github comment that no one would ever see again.
