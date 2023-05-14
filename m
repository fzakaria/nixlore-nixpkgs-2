From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvscode-server: add NixOS module and tests
Date: Sun, 14 May 2023 12:30:57 +0000
Message-ID: <231435.rc1193138519@nixpkgs.nixlore.dev>
In-Reply-To: <231435.patch.1d37fe1526f1@nixpkgs.nixlore.dev>
References: <231435@nixpkgs.nixlore.dev> <231435.patch.1d37fe1526f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231435#discussion_r1193138519
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/openvscode-server.nix b/nixos/modules/services/web-apps/openvscode-server.nix
> @@ -0,0 +1,218 @@
> [...]
> +      package = mkOption {
> +        default = pkgs.openvscode-server;
> +        defaultText = lib.literalExpression "pkgs.openvscode-server";
> +        description = lib.mdDoc ''
> +          Which openvscode-server derivation to use.
> +        '';
> +        type = types.package;
> +      };

```suggestion
      package = mkPackageOptionMD pkgs "openvscode-server" { };
```
