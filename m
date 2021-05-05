From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: add option execWheelOnly
Date: Wed, 05 May 2021 20:14:05 +0000
Message-ID: <121791.rc626867155@nixpkgs.nixlore.dev>
In-Reply-To: <121791.patch.5624aa9f812a@nixpkgs.nixlore.dev>
References: <121791@nixpkgs.nixlore.dev> <121791.patch.5624aa9f812a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121791#discussion_r626867155
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/sudo.nix b/nixos/modules/security/sudo.nix
> @@ -216,9 +225,20 @@ in
> [...]
>        '';
>  
> -    security.wrappers = {
> -      sudo.source = "${cfg.package.out}/bin/sudo";
> -      sudoedit.source = "${cfg.package.out}/bin/sudoedit";
> +    security.wrappers = let
> +      owner = "root";
> +      group = if cfg.execWheelOnly then "wheel" else "root";

Uhm, `owner = "root"`, setuid, etc. seem to be the default already, why are you setting them?
Also, I would have suggested to use a `mkIf cfg.execWheelOnly`, but  I'm not sure it works here:
I looked at the `security.wrappers` module and found out (quite shockingly) that it's not a submodule but untyped `attrs`. This is bad for usability and also makes the module not documented in the options manual section. This is going to be the next thing I'll work on.
