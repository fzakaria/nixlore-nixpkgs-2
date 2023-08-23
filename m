From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hddfancontrol: init at 1.5.1 (plus nixos module)
Date: Wed, 23 Aug 2023 17:22:54 +0000
Message-ID: <239801.rc1303328373@nixpkgs.nixlore.dev>
In-Reply-To: <239801.patch.12b3178bd22e@nixpkgs.nixlore.dev>
References: <239801@nixpkgs.nixlore.dev> <239801.patch.12b3178bd22e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239801#discussion_r1303328373
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/hddfancontrol.nix b/nixos/modules/services/hardware/hddfancontrol.nix
> @@ -0,0 +1,67 @@
> [...]
> +      ["-p"] cfg.pwmPaths
> +      (lib.optional cfg.smartctl "--smartctl")
> +      cfg.extraArgs
> +    ]; in {
> +      systemd.packages = [pkgs.hddfancontrol];
> +
> +      systemd.services.hddfancontrol = {
> +        enable = true;

The default is `true`.
```suggestion
```
