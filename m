From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Tue, 04 Aug 2020 19:36:09 +0000
Message-ID: <92106.rc465284808@nixpkgs.nixlore.dev>
In-Reply-To: <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev> <92106.patch.2a49db6a89ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#discussion_r465284808
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/transmission.nix b/nixos/modules/services/torrent/transmission.nix
> @@ -100,103 +109,324 @@ in
> [...]
> -      serviceConfig.User = cfg.user;
> -      serviceConfig.Group = cfg.group;
> -      # NOTE: transmission has an internal umask that also must be set (in settings.json)
> -      serviceConfig.UMask = "0002";
> +      serviceConfig = {
> +        # Use "+" because credentialsFile may not be accessible to User= or Group=.
> +        ExecStartPre = "+" + pkgs.writeShellScript "transmission-prestart" ''
> +          set -eux

the x here does just generate log entries
```suggestion
          set -eu
```
