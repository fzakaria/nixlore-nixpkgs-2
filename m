From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: start emacs service with the graphical-session
Date: Sun, 30 Jul 2023 11:59:42 +0000
Message-ID: <246008.rc1278557050@nixpkgs.nixlore.dev>
In-Reply-To: <246008.rc1278305172@nixpkgs.nixlore.dev>
References: <246008@nixpkgs.nixlore.dev> <246008.rc1278305172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246008#discussion_r1278557050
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

> Guarding this behind stateVersion seems odd to me. It has nothing to do with on-disk state.

`stateVersion` is not used only for state but also for breaking behaviour.

> This option does not need to compose. You can't both want it and not want it.

A `startWithGraphical` bool option has several issues:
- Poor composability (yes, I think this is important to think about _all_ the time in NixOS modules)
- Imprecise naming: This option doesn't actually mean "start with graphical". It means start _only_ with graphical.

Making this a string option, let's say `startWithSystemdTarget` instead solves both of these issues.
