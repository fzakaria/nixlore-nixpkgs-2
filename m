From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Systemd shutdown ramfs fixup
Date: Sun, 24 Apr 2022 19:11:21 +0000
Message-ID: <170123.rc857167220@nixpkgs.nixlore.dev>
In-Reply-To: <170123.patch.69d804751678@nixpkgs.nixlore.dev>
References: <170123@nixpkgs.nixlore.dev> <170123.patch.69d804751678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170123#discussion_r857167220
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-types.nix b/nixos/lib/systemd-types.nix
> @@ -34,4 +34,36 @@ rec {
>  
>    automounts = with types; listOf (submodule [ stage2AutomountOptions unitConfig automountConfig ]);
>    initrdAutomounts = with types; attrsOf (submodule [ stage1AutomountOptions unitConfig automountConfig ]);
> +
> +  initrdContents = types.attrsOf (types.submodule ({ config, options, name, ... }: {
> +    options = {
> +      enable = mkEnableOption "copying of this file to initrd and symlinking it" // { default = true; };

```suggestion
      enable = mkEnableOption "copying of this file and symlinking it" // { default = true; };
```
