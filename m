From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Sat, 18 Feb 2023 21:42:17 +0000
Message-ID: <201780.rc1111115539@nixpkgs.nixlore.dev>
In-Reply-To: <201780.patch.bdb0566f8b78@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev> <201780.patch.bdb0566f8b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1111115539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -0,0 +1,96 @@
> [...]
> +      default = "/run/nextcloud-notify_push/sock";
> +      description = lib.mdDoc "Socket path to use for notify_push";
> +    };
> +
> +    logLevel = lib.mkOption {
> +      type = lib.types.enum [ "error" "warn" "info" "debug" "trace" ];
> +      default = "error";
> +      description = lib.mdDoc "Log level";

```suggestion
      description = "Which package to use for notify_push";
    };

    socketPath = lib.mkOption {
      type = lib.types.str;
      default = "/run/nextcloud-notify_push/sock";
      description = "Socket path to use for notify_push";
    };

    logLevel = lib.mkOption {
      type = lib.types.enum [ "error" "warn" "info" "debug" "trace" ];
      default = "error";
      description = "Log level";
```
