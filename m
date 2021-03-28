From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/github-runner: init at v2.277.1
Date: Sun, 28 Mar 2021 22:01:05 +0000
Message-ID: <116775.rc602938989@nixpkgs.nixlore.dev>
In-Reply-To: <116775.patch.a68dac1e9938@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev> <116775.patch.a68dac1e9938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775#discussion_r602938989
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/github-runner.nix b/nixos/modules/services/continuous-integration/github-runner.nix
> @@ -0,0 +1,289 @@
> [...]
> +      type = types.nullOr types.str;
> +      description = ''
> +        Name of the runner to configure. Defaults to the hostname.
> +
> +        Changing this option triggers a new runner registration.
> +      '';
> +      example = "nixos";
> +      default = null;

I have testet your PR, work fine so far :-) But get following error if I do not set option `name`. 
```
error: cannot coerce null to a string

       at /nix/store/rfxj941pv6yf3p2rikhx8wsw3y1q7m34-source/nixos/modules/services/continuous-integration/github-runner.nix:6:18:

            5|   svcName = "github-runner";
            6|   systemdUser = "${svcName}-${cfg.name}";
             |                  ^
            7|   systemdDir = "${svcName}/${cfg.name}";
```
Looks like hostname is not set as default as described. But maybe I have done something wrong? But after setting name it works fine for me.
