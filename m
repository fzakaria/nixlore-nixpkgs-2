From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 6.12 -> 6.13, add email module options
Date: Thu, 22 Sep 2022 15:10:51 +0000
Message-ID: <188575.rc977780220@nixpkgs.nixlore.dev>
In-Reply-To: <188575.patch.73f09f2145b4@nixpkgs.nixlore.dev>
References: <188575@nixpkgs.nixlore.dev> <188575.patch.73f09f2145b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188575#discussion_r977780220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
> @@ -115,10 +171,15 @@ in
> [...]
>      environment.etc."pgadmin/config_system.py" = {
> -      text = formatPy cfg.settings;
> +      text =
> +        (if cfg.emailServer.enable then ''
> +          with open("${cfg.emailServer.passwordFile}") as f:
> +            pw = f.read()
> +          MAIL_PASSWORD = pw
> +        '' else "") + formatPy cfg.settings;

```suggestion
      text = lib.optional cfg.emailServer.enable then ''
          with open("${cfg.emailServer.passwordFile}") as f:
            pw = f.read()
          MAIL_PASSWORD = pw
        '' + formatPy cfg.settings;
```
