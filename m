From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanata: init
Date: Mon, 25 Jul 2022 14:13:21 +0000
Message-ID: <182756.rc928934454@nixpkgs.nixlore.dev>
In-Reply-To: <182756.rc928772624@nixpkgs.nixlore.dev>
References: <182756@nixpkgs.nixlore.dev> <182756.rc928772624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182756#discussion_r928934454
X-GitHub-Login: jian-lin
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

In general I agree.

One question: if we remove `enableCmd`, it will be hard to generate the config file.

``` lisp
(defcfg
      ${lib.strings.optionalString keyboard.enableCmd "danger-enable-cmd yes"}
      linux-dev ${keyboard.device})
```
