From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Tue, 06 Dec 2022 17:14:20 +0000
Message-ID: <201081.rc1041247026@nixpkgs.nixlore.dev>
In-Reply-To: <201081.patch.8f14c05c504b@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev> <201081.patch.8f14c05c504b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1041247026
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/supergfxd.nix b/nixos/modules/services/hardware/supergfxd.nix
> @@ -0,0 +1,38 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ pkgs.supergfxctl ];
> +
> +    environment.etc."supergfxd.conf" = lib.mkIf (cfg.settings != null) (ini.generate "supergfxd.conf" cfg.settings);

Should be
```nix
environment.etc."supergfxd.conf".source = #...
```
