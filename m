From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support systemd-portabled
Date: Fri, 30 Sep 2022 12:27:22 +0000
Message-ID: <193502.rc984537518@nixpkgs.nixlore.dev>
In-Reply-To: <193502.patch.fcd508704649@nixpkgs.nixlore.dev>
References: <193502@nixpkgs.nixlore.dev> <193502.patch.fcd508704649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193502#discussion_r984537518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -151,7 +151,11 @@ let
> [...]
>        "dbus-org.freedesktop.hostname1.service"
>        "systemd-hostnamed.service"
> -    ] ++ [
> +    ] ++ optionals cfg.package.withPortabled [
> +      "dbus-org.freedesktop.portable1.service"
> +      "systemd-portabled.service"
> +    ]
> +    ++ [

```suggestion
    ] ++ [
```
