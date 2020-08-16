From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Sun, 16 Aug 2020 11:12:50 +0000
Message-ID: <93654.rc471099577@nixpkgs.nixlore.dev>
In-Reply-To: <93654.patch.ce9f0c42f9b0@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev> <93654.patch.ce9f0c42f9b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#discussion_r471099577
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -16,6 +16,11 @@ in
>          description = "User account under which Jellyfin runs.";
>        };
>  
> +      package = mkDefault (
> +        if versionAtLeast config.system.stateVersion "20.09" then pkgs.jellyfin
> +        else pkgs.jellyfin_10_5
> +      );

```suggestion
      package = mkOption {
        type = types.package;
        example = literalExample "pkgs.jellyfin";
        description = ''
          Jellyfin package to use.
        '';
      };
```

then you can add this to the configuration part:

```nix
    services.jellyfin.package =
      mkDefault (if versionAtLeast config.system.stateVersion "20.09" then pkgs.jellyfin
        else pkgs.jellyfin_10_5);
```

and finally, you can replace `pkgs.jellyfin` by `cfg.package` in the `ExecStart` line of the configuration part.
