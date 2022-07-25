From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanata: init
Date: Mon, 25 Jul 2022 13:53:44 +0000
Message-ID: <182756.rc928912519@nixpkgs.nixlore.dev>
In-Reply-To: <182756.rc928772624@nixpkgs.nixlore.dev>
References: <182756@nixpkgs.nixlore.dev> <182756.rc928772624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182756#discussion_r928912519
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/kanata.nix b/nixos/modules/services/hardware/kanata.nix
> @@ -0,0 +1,173 @@
> [...]
> +  options.services.kanata = {
> +    enable = mkEnableOption "kanata";
> +    package = mkOption {
> +      type = types.package;
> +      default =
> +        if any (keyboard: keyboard.enableCmd) (attrValues cfg.keyboards)
> +        then pkgs.kanata-with-cmd
> +        else pkgs.kanata;

was thinking about removing `enableCmd` on the keyboard definitions, setting the example here to `pkgs.kanata-with-cmd`, and making a note in the description that users of commands will have to change the package to `kanata-with-cmd`. that would keep the module simpler and acknowledge more explicitly that there's multiple packages with different feature sets.
