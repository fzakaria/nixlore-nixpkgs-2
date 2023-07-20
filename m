From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-lock-handler: init at 2.4.1
Date: Thu, 20 Jul 2023 07:20:03 +0000
Message-ID: <228063.rc1269036481@nixpkgs.nixlore.dev>
In-Reply-To: <228063.patch.a4b6d58b19c0@nixpkgs.nixlore.dev>
References: <228063@nixpkgs.nixlore.dev> <228063.patch.a4b6d58b19c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228063#discussion_r1269036481
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/systemd-lock-handler/default.nix b/nixos/modules/services/system/systemd-lock-handler/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  options.services.systemd-lock-handler = {
> +    enable = mkEnableOption (lib.mdDoc "systemd-lock-handler");
> +    package = mkOption {
> +      default = pkgs.systemd-lock-handler;
> +      defaultText = literalExpression "pkgs.systemd-lock-handler";
> +      type = types.package;
> +      description = lib.mdDoc "systemd-lock-handler package to use.";
> +    };

There seems to be a helper, like `mkEnableOption`, for this:

```suggestion
    package = mkPackageOption pkgs "systemd-lock-handler" { };
```
