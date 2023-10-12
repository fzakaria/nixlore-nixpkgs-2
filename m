From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/modules/projecteur: init
Date: Thu, 12 Oct 2023 17:47:37 +0000
Message-ID: <260702.rc1357186887@nixpkgs.nixlore.dev>
In-Reply-To: <260702.rc1357180643@nixpkgs.nixlore.dev>
References: <260702@nixpkgs.nixlore.dev> <260702.rc1357180643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260702#discussion_r1357186887
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/projecteur.nix b/nixos/modules/programs/projecteur.nix
> @@ -0,0 +1,22 @@
> [...]
> +    enable = lib.mkEnableOption (lib.mdDoc "projecteur");
> +    package = lib.mkPackageOptionMD pkgs "projecteur" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment = {
> +      systemPackages = [ cfg.package ];
> +      services.udev.packages = [ cfg.package ];

no the option environment.services does not exist, the code should be
```
    environment.systemPackages = [ cfg.package ];
    services.udev.packages = [ cfg.package ];
```
