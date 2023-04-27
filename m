From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darling: init at unstable-2023-05-02
Date: Thu, 27 Apr 2023 20:35:57 +0000
Message-ID: <227765.rc1179651574@nixpkgs.nixlore.dev>
In-Reply-To: <227765.patch.1e39c977f732@nixpkgs.nixlore.dev>
References: <227765@nixpkgs.nixlore.dev> <227765.patch.1e39c977f732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227765#discussion_r1179651574
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/darling.nix b/nixos/modules/programs/darling.nix
> @@ -0,0 +1,27 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf config.programs.darling.enable {
> +    security.wrappers.darling = {
> +      source = "${pkgs.darling}/bin/darling";

```suggestion
      package = mkPackageOptionMD pkgs "darling" {};
    };
  };

  config = mkIf config.programs.darling.enable {
    security.wrappers.darling = {
      source = lib.getExe config.programs.darling.package;
```
