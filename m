From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Sat, 03 Apr 2021 02:29:22 +0000
Message-ID: <113244.rc606601729@nixpkgs.nixlore.dev>
In-Reply-To: <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.patch.6d76ab1e4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r606601729
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
> @@ -0,0 +1,222 @@
> [...]
> +      cron.systemCronJobs = [ "*/20 * * * * ${cfg.python}/bin/gitsrht-periodic" ];
> +      fcgiwrap.enable = true;
> +
> +      openssh.extraConfig = ''
> +        AuthorizedKeysCommand /etc/ssh/gitsrht-dispatch "%u" "%h" "%t" "%k"
> +        AuthorizedKeysCommandUser root
> +        PermitUserEnvironment SRHT_*
> +      '';

```suggestion
      openssh.authorizedKeysCommand = ''/etc/ssh/gitsrht-dispatch "%u" "%h" "%t" "%k"'';
      openssh.authorizedKeysCommandUser = "root";
      openssh.extraConfig = ''
        PermitUserEnvironment SRHT_*
      '';
```
