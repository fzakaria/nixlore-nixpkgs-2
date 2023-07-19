From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freshrss: authType option
Date: Wed, 19 Jul 2023 17:53:47 +0000
Message-ID: <243850.rc1268445570@nixpkgs.nixlore.dev>
In-Reply-To: <243850.patch.c4d28ff16125@nixpkgs.nixlore.dev>
References: <243850@nixpkgs.nixlore.dev> <243850.patch.c4d28ff16125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243850#discussion_r1268445570
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
> @@ -255,20 +270,30 @@ in
> [...]
> -              # install with settings
> -              ./cli/do-install.php ${settingsFlags}
> -              ./cli/create-user.php --user ${cfg.defaultUser} --password "$(cat ${cfg.passwordFile})"
> -            fi
> -          '';
> +          script =
> +            let
> +              userScriptArgs = "--user ${cfg.defaultUser} --password \"$(cat ${cfg.passwordFile})\"";

```suggestion
              userScriptArgs = ''--user ${cfg.defaultUser} --password "$(cat ${cfg.passwordFile})"'';
```
