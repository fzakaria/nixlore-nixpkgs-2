From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Tue, 21 Feb 2023 14:02:46 +0000
Message-ID: <201780.rc1113110093@nixpkgs.nixlore.dev>
In-Reply-To: <201780.rc1111932780@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev> <201780.rc1111932780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1113110093
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -0,0 +1,98 @@
> [...]
> +      type = lib.types.enum [ "error" "warn" "info" "debug" "trace" ];
> +      default = "error";
> +      description = "Log level";
> +    };
> +  } // (
> +    lib.listToAttrs (
> +      map (
> +        opt: lib.nameValuePair opt (options.services.nextcloud.config.${opt} // {

You're missing that I forgot about `lib.genAttrs` :grimacing: 

Added now.

This has become quite a few commits now… do you think I should squash some of them?
