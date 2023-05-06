From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zwave-js: module init, zwave-js-server: init at 1.33.0
Date: Sat, 06 May 2023 19:09:05 +0000
Message-ID: <230380.rc1186735301@nixpkgs.nixlore.dev>
In-Reply-To: <230380@nixpkgs.nixlore.dev>
References: <230380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230380#discussion_r1186735301
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js-server.nix b/nixos/modules/services/home-automation/zwave-js-server.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +    users.users."${cfg.user}" = {
> +      isSystemUser = true;
> +      inherit (cfg) group;
> +      extraGroups = [ "dialout" ];
> +    };
> +
> +    users.groups."${cfg.group}" = {};

```nix
systemd.services.zwave-js-server.serviceConfig = {
  DynamicUser = true;
  User = "zwave-js";
  SupplementaryGroups = [ "dialout" ];
}
```

Not sure why we'd need a customizable user to run as.
