From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Sat, 15 May 2021 16:42:55 +0000
Message-ID: <123046.rc632980928@nixpkgs.nixlore.dev>
In-Reply-To: <123046.rc632977195@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.rc632977195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r632980928
X-GitHub-Login: erikarvstedt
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

It's (in this case, insignificantly) slower because the payload [gets transformed](https://github.com/NixOS/nixpkgs/blob/73e0dd4b291d961dd741c53c95b6c497b1c533d4/lib/modules.nix#L589) to 
```
 {
      users.${defaultUser} = {
        group = mkIf condition defaultUser;
        uid = mkIf condition config.ids.uids.paperless;
        home = mkIf condition cfg.dataDir;
      };
      ...
}
```
I'd just avoid `mkIf` unless explicitly needed.
