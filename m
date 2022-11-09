From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/osk-sdl: init
Date: Wed, 09 Nov 2022 08:32:40 +0000
Message-ID: <184833.rc1017609603@nixpkgs.nixlore.dev>
In-Reply-To: <184833.patch.d8c928b42291@nixpkgs.nixlore.dev>
References: <184833@nixpkgs.nixlore.dev> <184833.patch.d8c928b42291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184833#discussion_r1017609603
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/osk-sdl.nix b/nixos/modules/system/boot/osk-sdl.nix
> @@ -0,0 +1,92 @@
> [...]
> +    enable = mkEnableOption (lib.mdDoc "osk-sdl in initrd") // {
> +      description = lib.mdDoc ''
> +        Whether to enable the osk-sdl on-screen keyboard in initrd to unlock LUKS.
> +      '';
> +    };
> +  };
> +
> +  config = {

```suggestion
  config = mkIf cfg.enable {
```
You could use something like that to fix the comment that @ElvishJerricco made earlier.
