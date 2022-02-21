From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway: respect systemdSupport and dbusSupport
Date: Mon, 21 Feb 2022 20:28:45 +0000
Message-ID: <160972.rc811412573@nixpkgs.nixlore.dev>
In-Reply-To: <160972.patch.e0fcacf6f2c6@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev> <160972.patch.e0fcacf6f2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972#discussion_r811412573
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/wrapper.nix b/pkgs/applications/window-managers/sway/wrapper.nix
> @@ -23,6 +24,7 @@ let
>         ${extraSessionCommands}
>         export _SWAY_WRAPPER_ALREADY_EXECUTED=1
>       fi
> +     '' + lib.optionalString dbusSupport ''

```suggestion
   '' + lib.optionalString dbusSupport ''
```

Nit: IMO it's more readable that way (and AFAIK that's our usual style).
