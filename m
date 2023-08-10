From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: add `package` option
Date: Thu, 10 Aug 2023 18:56:01 +0000
Message-ID: <248390.rc1290559027@nixpkgs.nixlore.dev>
In-Reply-To: <248390.patch.e0fad0515b78@nixpkgs.nixlore.dev>
References: <248390@nixpkgs.nixlore.dev> <248390.patch.e0fad0515b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248390#discussion_r1290559027
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -61,6 +61,15 @@ in {
> [...]
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.picom;
> +      defaultText = literalExpression "pkgs.picom";
> +      description = lib.mdDoc ''
> +        The picom package to use.
> +      '';
> +    };

```suggestion
    package = mkPackageOptionMD pkgs "picom" { };
```
