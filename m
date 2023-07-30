From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: start emacs service with the graphical-session
Date: Sun, 30 Jul 2023 09:41:02 +0000
Message-ID: <246008.rc1278539683@nixpkgs.nixlore.dev>
In-Reply-To: <246008.rc1278305172@nixpkgs.nixlore.dev>
References: <246008@nixpkgs.nixlore.dev> <246008.rc1278305172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246008#discussion_r1278539683
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
> @@ -80,6 +80,15 @@ in
>          using the EDITOR environment variable.
>        '';
>      };
> +
> +    startWithGraphical = mkOption {

> I think this new option make sense and better than introducing breaking behavior. People who use terminal client won't need graphical session.
 
Boolean options compose extremely poorly, in the future there might be another use case "warranting" an option and then you have two mutually exclusive options.
If there was to be a top-level option it should absolutely not be a boolean.

> People who use terminal client won't need graphical session.

My suggested approach will not break anything for people who use X terminals. This change would only break things for people who:
- Have a graphical setup
- And try to launch emacsclient from a TTY without the graphical session running

This is a very small price to pay for better long term maintainability and simplicity, people who need a graphical setup & start emacsclient from a tty are the only ones who will have to override the systemd unit's `wantedBy`.
