From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Start decoupling X and graphics support with `videoDrivers`
Date: Mon, 10 Jan 2022 02:59:10 +0000
Message-ID: <153808.rc780872462@nixpkgs.nixlore.dev>
In-Reply-To: <153808.patch.60820edab26a@nixpkgs.nixlore.dev>
References: <153808@nixpkgs.nixlore.dev> <153808.patch.60820edab26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153808#discussion_r780872462
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -620,6 +594,9 @@ in
>        in optional (driver != null) ({ inherit name; modules = []; driverName = name; display = true; } // driver));
>  
>      assertions = [
> +      { assertion = hardware.graphics.enabled;
> +        message = "X11 required hardware.graphics.enabled to be true, until graphics drivers and X settings are further decoupled.";

```suggestion
        message = "X11 requires hardware.graphics.enabled to be true, until graphics drivers and X settings are further decoupled.";
```
