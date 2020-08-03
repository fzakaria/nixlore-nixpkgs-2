From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gitea: update service configuration
Date: Mon, 03 Aug 2020 12:57:26 +0000
Message-ID: <94291.rc464395638@nixpkgs.nixlore.dev>
In-Reply-To: <94291.patch.31ce2636a421@nixpkgs.nixlore.dev>
References: <94291@nixpkgs.nixlore.dev> <94291.patch.31ce2636a421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94291#discussion_r464395638
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -162,6 +162,44 @@ in
> [...]
> +        backupDir = mkOption {
> +          type = types.str;
> +          default = "${cfg.stateDir}/dump";
> +          description = "Path to the dump files.";
> +        };
> +      };
> +
> +      ssh = {

I still feel that these options provide no extra value. All these options do is copy values to the configuration file which can be accomplished with this configuration instead:
```
services.gitea.settings.DISABLE_SSH = false;
services.gitea.settings.SSH_PORT = 22;

# instead of

services.gitea.ssh.enable = true;
services.gitea.ssh.clonePort = 22;
```

You see the difference between the `ssh` and `lfs` options you provided: the `lfs` options "do" more in the module. They don't just copy values into configuration, they tweak the `systemd` service (`ReadWritePaths`), they provision directories (`systemd.tmpfiles.rules`).
