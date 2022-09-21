From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/listmonk: init module
Date: Wed, 21 Sep 2022 18:53:09 +0000
Message-ID: <188949.rc976882995@nixpkgs.nixlore.dev>
In-Reply-To: <188949.rc975940465@nixpkgs.nixlore.dev>
References: <188949@nixpkgs.nixlore.dev> <188949.rc975940465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188949#discussion_r976882995
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -0,0 +1,223 @@
> [...]
> +        Type = "exec";
> +        EnvironmentFile = mkIf (cfg.secretFile != null) [ cfg.secretFile ];
> +        ExecStartPre = [
> +          # StateDirectory cannot be used when DynamicUser = true is set this way.
> +          # Indeed, it will try to create all the folders and realize one of them already exist.
> +          # Therefore, we have to create it ourselves.
> +          # $STATE_DIRECTORY is not available at this step.
> +          ''${pkgs.coreutils}/bin/mkdir -p "''${STATE_DIRECTORY}/listmonk/uploads"''

@aanderse No problem, if I do use `DynamicUser = true;` with multiple entries such that prefixes of some are in the array, here's the error:
```
machine # [    8.743574] systemd[945]: listmonk.service: Failed to set up special execution directory in /var/lib: File exists
machine # [    8.745210] nscd[880]: 880 monitoring directory `/etc` (2)
machine # [    8.745777] systemd[945]: listmonk.service: Failed at step STATE_DIRECTORY spawning /nix/store/bii7l73s4mldagsfrn86161xzsns1810-listmonk-2.2.0/bin/listmonk: File exists
machine # [    8.747025] nscd[880]: 880 monitoring file `/etc/passwd` (1)
machine # [    8.747586] systemd[1]: listmonk.service: Control process exited, code=exited, status=238/STATE_DIRECTORY
```

@mweinelt told me that he thinks that DynamicUser + multiple StateDirectories this way is not supported (or is this a bug?) (let me know if I'm wrong).

Therefore, I have to create it in the `ExecPreStart` manually.
