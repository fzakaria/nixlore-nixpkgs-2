From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sun, 21 Feb 2021 09:29:47 +0000
Message-ID: <113244.rc579778730@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r579778730
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
> @@ -0,0 +1,179 @@
> [...]
> +
> +  config = with scfg; lib.mkIf (cfg.enable && elem "git" cfg.services) {
> +    # sshd refuses to run with `Unsafe AuthorizedKeysCommand ... bad ownership or modes for directory /nix/store`
> +    environment.etc."ssh/gitsrht-dispatch" = {
> +      mode = "0755";
> +      text = ''
> +        #! ${pkgs.stdenv.shell}
> +        ${cfg.python}/bin/gitsrht-dispatch $@

This looks like a potential whitespace error with the `$@` variable without quotes... but I'm not sure.
