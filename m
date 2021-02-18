From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Thu, 18 Feb 2021 01:48:44 +0000
Message-ID: <112322.rc578069072@nixpkgs.nixlore.dev>
In-Reply-To: <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r578069072
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,133 @@
> [...]
> +        wantedBy = [ "multi-user.target" ];
> +        restartTriggers = [ configFile ];
> +        reloadIfChanged = true; # allow reloads for more service availability
> +        unitConfig = {
> +          ConditionFileNotEmpty = ""; # override upstream
> +        };
> +        serviceConfig = {
> +          Environment = "HOME=$STATE_DIRECTORY";

The environment variable `STATE_DIRECTORY` may be a colon-separated list of directories, so use this instead to ensure it continues to work in the event an user adds an entry to `systemd.services.step-ca.serviceConfig.StateDirectory`:

```suggestion
          Environment = "HOME=%S/step-ca";
```

`%S` expands to `/var/lib`.
