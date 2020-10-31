From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules: fix systemd start rate-limits
Date: Sat, 31 Oct 2020 15:38:13 +0000
Message-ID: <97512.rc515508903@nixpkgs.nixlore.dev>
In-Reply-To: <97512.rc515504821@nixpkgs.nixlore.dev>
References: <97512@nixpkgs.nixlore.dev> <97512.rc515504821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97512#discussion_r515508903
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -888,9 +890,13 @@ in
> [...]
> -      in optional
> +        hasDeprecated = builtins.hasAttr "StartLimitInterval" service.serviceConfig;
> +      in (optional
>        (type == "oneshot" && (restart == "always" || restart == "on-success"))
>        "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'")
> +      ++ (optional hasDeprecated ''Service '${name}.service' uses the attribute
> +      StartLimitInterval in the Service section, which is deprecated. See
> +      https://github.com/NixOS/nixpkgs/issues/45786.''))

Suggestion for the whole `warnings` block:

```nix
    warnings = concatLists (
      mapAttrsToList
        (name: service:
          let
            type = service.serviceConfig.Type or "";
            restart = service.serviceConfig.Restart or "no";
            hasDeprecated = builtins.hasAttr "StartLimitInterval" service.serviceConfig;
          in
            concatLists [
              (optional (type == "oneshot" && (restart == "always" || restart == "on-success"))
                "Service '${name}.service' with 'Type=oneshot' cannot have 'Restart=always' or 'Restart=on-success'"
              )
              (optional hasDeprecated
                "Service '${name}.service' uses the attribute 'StartLimitInterval' in the Service section, which is deprecated. See https://github.com/NixOS/nixpkgs/issues/45786."
              )
            ]
        )
        cfg.services
    );
```
