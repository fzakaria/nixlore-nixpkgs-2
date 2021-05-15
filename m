From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Sat, 15 May 2021 16:06:31 +0000
Message-ID: <123046.rc632977195@nixpkgs.nixlore.dev>
In-Reply-To: <123046.patch.6e1421013a29@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.patch.6e1421013a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r632977195
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless-ng.nix b/nixos/modules/services/misc/paperless-ng.nix
> @@ -0,0 +1,197 @@
> [...]
> +      # Bind to `paperless-ng-consumer` so that the server never runs
> +      # during migrations
> +      bindsTo = [ "paperless-ng-consumer.service" ];
> +      after = [ "paperless-ng-consumer.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +    };
> +
> +    users = optionalAttrs (cfg.user == defaultUser) {

```suggestion
    users = mkIf (cfg.user == defaultUser) {
```
