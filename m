From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: add option execWheelOnly
Date: Wed, 05 May 2021 20:30:47 +0000
Message-ID: <121791.rc626876758@nixpkgs.nixlore.dev>
In-Reply-To: <121791.rc626867155@nixpkgs.nixlore.dev>
References: <121791@nixpkgs.nixlore.dev> <121791.rc626867155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121791#discussion_r626876758
X-GitHub-Login: dotlambda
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

> Also, I would have suggested to use a `mkIf cfg.execWheelOnly`, but I'm not sure it works here:

That's what I tried first, didn't work.

> Uhm, `owner = "root"`, setuid, etc. seem to be the default already, why are you setting them?

Because if `permissions` is set, the other defaults no longer apply:
https://github.com/NixOS/nixpkgs/blob/eadffd915463ecbc93f7dc856b7059bd816e6b6a/nixos/modules/security/wrappers/default.nix#L67-L86

> I looked at the `security.wrappers` module and found out (quite shockingly) that it's not a submodule but untyped `attrs`. This is bad for usability and also makes the module not documented in the options manual section. This is going to be the next thing I'll work on.

Ping me in that pull request and I'll be happy to review it!
