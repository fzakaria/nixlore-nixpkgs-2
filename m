From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Package only built component units
Date: Thu, 12 May 2022 12:13:47 +0000
Message-ID: <172652.rc871303848@nixpkgs.nixlore.dev>
In-Reply-To: <172652.patch.cbcc746f8f52@nixpkgs.nixlore.dev>
References: <172652@nixpkgs.nixlore.dev> <172652.patch.cbcc746f8f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172652#discussion_r871303848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
> @@ -81,8 +83,11 @@ in
>        "systemd-logind.service"
>        "autovt@.service"
>        "systemd-user-sessions.service"
> +    ] ++ (optionals systemd.withImportd [
>        "dbus-org.freedesktop.import1.service"
> +    ]) ++ (optionals systemd.withMachined [
>        "dbus-org.freedesktop.machine1.service"
> +    ]) ++ [

```suggestion
    ] ++ optionals systemd.withImportd [
      "dbus-org.freedesktop.import1.service"
    ] ++ optionals systemd.withMachined [
      "dbus-org.freedesktop.machine1.service"
    ] ++ [
```
