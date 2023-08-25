From: "saserr" <saserr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: add DB, DB_NAME and support for several _FILE options
Date: Fri, 25 Aug 2023 09:16:34 +0000
Message-ID: <251323.rc1305411980@nixpkgs.nixlore.dev>
In-Reply-To: <251323.rc1305393343@nixpkgs.nixlore.dev>
References: <251323@nixpkgs.nixlore.dev> <251323.rc1305393343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251323#discussion_r1305411980
X-GitHub-Login: saserr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -9,7 +9,7 @@ let
>    pkg = cfg.package;
>    boolToPython = b: if b then "True" else "False";
>  
> -  environment = { PYTHONPATH = pkg.pythonPath; } // cfg.settings;
> +  environment = { PYTHONPATH = pkg.pythonPath; } // (filterAttrs (_: value: value != null) cfg.settings);

To be honest, I wasn't sure how to best solve this. Let me explain the issue and maybe you have a better suggestion.

The issue is that if there is no default value, then `cfg.settings` doesn't build because `EMAIL_HOST_PASSWORD_FILE` becomes required for user to set. But if there is a default value, then it needs to be a proper file path since it is being read in `local_setting.py`. So I thought of two possible solutions:
1. create an empty file in /nix/store as default so that an empty `EMAIL_HOST_PASSWORD` is set in local_setting.py. The issue with this is that it would always override `EMAIL_HOST_PASSWORD` if it is set in some other way. For example, if someone adds an additional environment file with `EMAIL_HOST_PASSWORD` in `systemd.services.healthchecks`).
2. make it `null` so that we can detect this value not being set and exclude it from the environment file. This one seemed like it has no issue.
3. correctly handle if `EMAIL_HOST_PASSWORD_FILE` is an empty string in `local_settings.py` and use an empty string as default value for the `EMAIL_HOST_PASSWORD_FILE` option. This also has no issue that I can think of and could be used as an alternative solution.
