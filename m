From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add WORK_PATH to config, fix 1.20
Date: Sun, 09 Jul 2023 16:56:12 +0000
Message-ID: <241497.rc1257513111@nixpkgs.nixlore.dev>
In-Reply-To: <241497.rc1252939233@nixpkgs.nixlore.dev>
References: <241497@nixpkgs.nixlore.dev> <241497.rc1252939233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241497#discussion_r1257513111
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -15,6 +15,7 @@ let
>      APP_NAME = ${cfg.appName}
>      RUN_USER = ${cfg.user}
>      RUN_MODE = prod
> +    WORK_PATH = ${cfg.stateDir}

> I don't see much value changing the order of the freeform settings option and extraConfig.
> But maybe I just don't quite get what you mean with that^^

What I meant is: I couldn't add the `WORK_PATH` through extra config, because:

```ini
UNSECTIONED_CONFIG1 = value1

[section1]
SECTION_CONFIG = value2

EXTRA_CONFIG = value3
```

here, `EXTRA_CONFIG = value3` would be considered part of `[section1]`, even though it's meant to be unsectioned. There is also no code that could reasonably rely on this behavior, since the order of sections is essentially random and so the section that an unsectioned `extraConfig` is assigned to would also be random.

Also I don't think there is a way to denote a "non-section" in order to add more unsectioned values, so in my books moving the `extraConfig` up would be strictly an improvement, because it would allow adding unsectioned values at all.
