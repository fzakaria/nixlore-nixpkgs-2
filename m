From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add WORK_PATH to config, fix 1.20
Date: Sat, 08 Jul 2023 16:47:01 +0000
Message-ID: <241497.rc1257310519@nixpkgs.nixlore.dev>
In-Reply-To: <241497.rc1252939233@nixpkgs.nixlore.dev>
References: <241497@nixpkgs.nixlore.dev> <241497.rc1252939233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241497#discussion_r1257310519
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -15,6 +15,7 @@ let
>      APP_NAME = ${cfg.appName}
>      RUN_USER = ${cfg.user}
>      RUN_MODE = prod
> +    WORK_PATH = ${cfg.stateDir}

From https://github.com/go-gitea/gitea/pull/25330

> The "work path" priority is: WORK_PATH in app.ini > cmd arg --work-path > env var GITEA_WORK_DIR > builtin default

We seem to be doing something similar with `GITEA_WORK_DIR` at
https://github.com/NixOS/nixpkgs/blob/687ed41b532af50e440258159b4360e783bad87e/nixos/modules/services/misc/gitea.nix#L625
and
https://github.com/NixOS/nixpkgs/blob/687ed41b532af50e440258159b4360e783bad87e/nixos/modules/services/misc/gitea.nix#L665

Assuming the env var does not try to update the specified `app.ini`, this might be a more suitable place.
Or, alternatively, a `lib.mkDefault`ed `WORK_PATH = cfg.stateDir` in `config` similar to https://github.com/NixOS/nixpkgs/blob/687ed41b532af50e440258159b4360e783bad87e/nixos/modules/services/misc/gitea.nix#L391-L392

I don't know why one would want to manually override `WORK_PATH` when using the module, but ehh, maybe there are use-cases.
And both solutions would allow for that :)

I don't see much value changing the order of the freeform `settings` option and `extraConfig`.
But maybe I just don't quite get what you mean with that^^
