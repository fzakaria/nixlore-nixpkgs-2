From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.54 -> 0.3.55, V4L2 fixes
Date: Tue, 12 Jul 2022 14:38:26 +0000
Message-ID: <181216.rc919054888@nixpkgs.nixlore.dev>
In-Reply-To: <181216@nixpkgs.nixlore.dev>
References: <181216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181216#discussion_r919054888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -177,7 +181,8 @@ in {
> [...]
>  
>      environment.systemPackages = [ cfg.package ]
> -                                 ++ lib.optional cfg.jack.enable jack-libs;
> +                                 ++ lib.optional cfg.jack.enable jack-libs
> +                                 ++ lib.optional cfg.v4l2.enable cfg.package.v4l2;
>  
>      systemd.packages = [ cfg.package ]
>                         ++ lib.optional cfg.pulse.enable cfg.package.pulse;

```suggestion
      ++ lib.optional cfg.pulse.enable cfg.package.pulse;
```
