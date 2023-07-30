From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: start emacs service with the graphical-session
Date: Sun, 30 Jul 2023 11:40:07 +0000
Message-ID: <246008.rc1278554513@nixpkgs.nixlore.dev>
In-Reply-To: <246008.rc1278305172@nixpkgs.nixlore.dev>
References: <246008@nixpkgs.nixlore.dev> <246008.rc1278305172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246008#discussion_r1278554513
X-GitHub-Login: Atemu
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

Guarding this behind stateVersion seems odd to me. It has nothing to do with on-disk state.

This option does not need to compose. You can't both want it and not want it.  
You either get a sensible default for common use-cases or set it on your own terms.
