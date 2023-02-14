From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 14 Feb 2023 14:15:19 +0000
Message-ID: <216245.rc1105880742@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1105880742
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,58 @@
> [...]
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.linux-enable-ir-emitter;
> +        defaultText = "pkgs.linux-enable-ir-emitter";
> +        description = mdDoc ''
> +          Package to use for the Linux Enable IR Emitter service.
> +        '';
> +      };

```suggestion
      package = mkPackageOptionMD pkgs "linux-enable-ir-emitter" {} // {
        description = mdDoc "Package to use for the Linux Enable IR Emitter service.";
      };
```
