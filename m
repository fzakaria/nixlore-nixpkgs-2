From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Sat, 18 Feb 2023 21:41:56 +0000
Message-ID: <201780.rc1111115509@nixpkgs.nixlore.dev>
In-Reply-To: <201780.patch.bdb0566f8b78@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev> <201780.patch.bdb0566f8b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1111115509
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -0,0 +1,96 @@
> [...]
> +      description = lib.mdDoc "Log level";
> +    };
> +  } // (
> +    lib.listToAttrs (
> +      map (
> +        opt: lib.nameValuePair opt (options.services.nextcloud.config.${opt} // {
> +          default = config.services.nextcloud.config.${opt};
> +          defaultText = lib.mdDoc "config.services.nextcloud.config.${opt}";

```suggestion
          defaultText = "config.services.nextcloud.config.${opt}";
```

@ofborg eval
