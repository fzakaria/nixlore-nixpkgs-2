From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Sun, 03 Sep 2023 03:37:41 +0000
Message-ID: <242098.rc1314086627@nixpkgs.nixlore.dev>
In-Reply-To: <242098.rc1269891427@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.rc1269891427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1314086627
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-channel.nix b/nixos/modules/config/nix-channel.nix
> @@ -49,22 +79,30 @@ in
> [...]
> +    # it when empty.
>      environment.sessionVariables = {
>        NIX_PATH = cfg.nixPath;
>      };
>  
> -    system.activationScripts.nix-channel = stringAfter [ "etc" "users" ]
> -      ''
> +    nix.settings.nix-path = mkIf (! cfg.channel.enable) (mkDefault "");

> That seems like the behaviour that someone ripping out a formerly-mandatory system component to avoid non-flakes things would want, given that properly flakes-aware tools like `nixos-rebuild(8)` won't look at the Nix path when used correctly.

This is a weird position that doesn't make sense.

You can only use NIX_PATH at all, if you pass the --impure flag to these commands. If you dont, you'll get:
```
error: cannot look up '<nixpkgs>' in pure evaluation mode (use '--impure' to override)
```
If you're explicitly opting IN by passing the --impure flag, this behavior makes absolutely no sense.

Really, the problem is not setting nix-path to the empty string, the problem is https://github.com/NixOS/nix/issues/8890 and https://github.com/NixOS/nix/issues/8890
