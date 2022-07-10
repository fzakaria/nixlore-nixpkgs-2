From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `flake.lib.nixosSystem`: Allow `nixpkgs.system` to be set modularly; improve error message
Date: Sun, 10 Jul 2022 11:26:39 +0000
Message-ID: <177012.rc917381124@nixpkgs.nixlore.dev>
In-Reply-To: <177012.rc908467969@nixpkgs.nixlore.dev>
References: <177012@nixpkgs.nixlore.dev> <177012.rc908467969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177012#discussion_r917381124
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -280,6 +280,11 @@ in
>      system = mkOption {
>        type = types.str;
>        example = "i686-linux";
> +      default =
> +        throwIf
> +          (opt.system.highestPrio == (lib.mkOptionDefault {}).priority)
> +          ''The option ${opt.system} has not been set. Please set ${opt.hostPlatform} instead. Note that nixos-generate-config will set it in hardware-configuration.nix.''

Yeah I was trying to be too conservative (and too concise for that matter). The new message is:

```
error: Neither nixpkgs.hostPlatform nor or the legacy option nixpkgs.system has been set.
       You can set nixpkgs.hostPlatform in hardware-configuration.nix by re-running
       a recent version of nixos-generate-config.
       The option nixpkgs.system is still fully supported for NixOS 22.05 interoperability,
       but will be deprecated in the future, so we recommend to set nixpkgs.hostPlatform.
```
