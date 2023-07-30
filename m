From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: start emacs service with the graphical-session
Date: Sun, 30 Jul 2023 12:15:44 +0000
Message-ID: <246008.rc1278559103@nixpkgs.nixlore.dev>
In-Reply-To: <246008.rc1278305172@nixpkgs.nixlore.dev>
References: <246008@nixpkgs.nixlore.dev> <246008.rc1278305172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246008#discussion_r1278559103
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

You could do that but I don't see how that would improve composability at all.

The only difference would be that `startWithSystemdTarget` is quite a bit more low-level while `startWithGraphical` is more abstract. The former requires knowledge about systemd while the latter just requires the user to know whether they'll use their machine with a graphical interface or not.

I usually prefer creating abstract options because the whole point of NixOS is to abstract things away. Lower-level options are still available for those who want to customise deeply; they can disable this option and set up the unit/service config any way they like.

> Imprecise naming: This option doesn't actually mean "start with graphical". It means start only with graphical.

If we used precise names for everything, we'd get enterprise-ready names and I don't think anyone wants that.

I think the description provides enough background to communicate that fact but I'm not opposed to making it more exhaustive.
