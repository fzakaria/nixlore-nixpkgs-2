From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: Improve module conflict error messages
Date: Thu, 09 Feb 2023 07:54:47 +0000
Message-ID: <215455.rc1101089108@nixpkgs.nixlore.dev>
In-Reply-To: <215455.patch.fe734efc9c2c@nixpkgs.nixlore.dev>
References: <215455@nixpkgs.nixlore.dev> <215455.patch.fe734efc9c2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215455#discussion_r1101089108
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -184,18 +184,23 @@ rec {
>      if length defs == 1
>      then (head defs).value
>      else assert length defs > 1;
> -      throw "The option `${showOption loc}' is defined multiple times.\n${message}\nDefinition values:${showDefs defs}";
> +      throw "The option `${showOption loc}' is defined multiple times while it's expected to be unique.\n${message}\nDefinition values:${showDefs defs}";

The error currently looks like:
```
error: The option `programs.ssh.askPassword' has conflicting definitions, in `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/services/x11/desktop-managers/plasma5.nix' and `/nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/programs/seahorse.nix'.
```
(https://github.com/NixOS/nixpkgs/issues/75867)

The suggestion to use mkForce/mkDefault applies here as well I think.
