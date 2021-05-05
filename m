From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/jenkins: add `withCli` option
Date: Wed, 05 May 2021 19:45:09 +0000
Message-ID: <121756.rc626850139@nixpkgs.nixlore.dev>
In-Reply-To: <121756.patch.28c0fd1518f5@nixpkgs.nixlore.dev>
References: <121756@nixpkgs.nixlore.dev> <121756.patch.28c0fd1518f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121756#discussion_r626850139
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
> @@ -215,10 +237,21 @@ in {
> [...]
> +        __EOF__
> +
> +        chmod +x ${cfg.home}/jenkins-cli
> +        chown ${cfg.user}:${cfg.group} ${cfg.home}/jenkins-cli*
> +      '');
> 
>        serviceConfig = {
>          User = cfg.user;

```suggestion
        User = cfg.user;
        Group = cfg.group;
```
