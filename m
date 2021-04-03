From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 03 Apr 2021 02:31:49 +0000
Message-ID: <113244.rc606603060@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.ecec39ed0835@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.ecec39ed0835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r606603060
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/hg.nix b/nixos/modules/services/misc/sourcehut/hg.nix
> @@ -0,0 +1,178 @@
> [...]
> +      cron.systemCronJobs = [ "*/20 * * * * ${cfg.python}/bin/hgsrht-periodic" ]
> +        ++ optional cloneBundles "0 * * * * ${cfg.python}/bin/hgsrht-clonebundles";
> +
> +      openssh.extraConfig = ''
> +        AuthorizedKeysCommand /etc/ssh/hgsrht-dispatch "%u" "%h" "%t" "%k"
> +        AuthorizedKeysCommandUser root
> +        PermitUserEnvironment SRHT_*
> +      '';

```suggestion
      openssh.authorizedKeysCommand = ''/etc/ssh/hgsrht-dispatch "%u" "%h" "%t" "%k"'';
      openssh.authorizedKeysCommandUser = "root";
      openssh.extraConfig = '
        PermitUserEnvironment SRHT_*
      '';
```
