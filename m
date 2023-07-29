From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: start emacs service with the graphical-session
Date: Sat, 29 Jul 2023 14:12:35 +0000
Message-ID: <246008.rc1278305172@nixpkgs.nixlore.dev>
In-Reply-To: <246008.patch.d391373c40f5@nixpkgs.nixlore.dev>
References: <246008@nixpkgs.nixlore.dev> <246008.patch.d391373c40f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246008#discussion_r1278305172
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

I would rather not introduce a new top-level bool option.
My suggestion is to:

- Remove the option
- Move the behaviour to `wantedBy` (guarded by `stateVersion`)
- Add a release note documenting the breaking behaviour

Then someone who wishes for a different behaviour can directly override the system unit and we don't need another option.
