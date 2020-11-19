From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca
Date: Thu, 19 Nov 2020 15:24:39 +0000
Message-ID: <97225.rc526973723@nixpkgs.nixlore.dev>
In-Reply-To: <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
References: <97225@nixpkgs.nixlore.dev> <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97225#discussion_r526973723
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,76 @@
> [...]
> +        step-ca $(step path)/config/ca.json --password-file ${cfg.passwordFile}
> +      '';
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecReload = "/run/current-system/sw/bin/kill -HUP $MAINPID";
> +        PIDFile = "step-ca.pid";
> +        Restart = "on-failure";
> +        WorkingDirectory = cfg.dataDir;

I believe we can drop privileges by setting `DynamicUser = true` here. Additionally, it would be simpler to remove the `dataDir` option and use `StateDirectory` to let systemd manage `/var/lib/step-ca` instead.

http://0pointer.net/blog/dynamic-users-with-systemd.html
https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md

```suggestion
        DynamicUser = true;
        StateDirectory = "step-ca";
```
