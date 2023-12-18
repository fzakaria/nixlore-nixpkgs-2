From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Mon, 18 Dec 2023 19:25:56 +0000
Message-ID: <245005.rc1430562664@nixpkgs.nixlore.dev>
In-Reply-To: <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1430562664
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -0,0 +1,86 @@
> [...]
> +    package = mkPackageOption pkgs "monado" { };
> +
> +    defaultRuntime = mkEnableOption "" // mkOption {
> +      description = ''
> +        When enabled, set Monado as the default OpenXR runtime on the system.
> +      '';
> +    };
> +  };

Sorry, missed this the first time but why does this need a custom description?

```suggestion
    defaultRuntime = mkEnableOption "Monado as the default OpenXR runtime on the system";
  };
```
