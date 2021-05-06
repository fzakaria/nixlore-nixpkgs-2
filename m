From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/_6tunnel: init
Date: Thu, 06 May 2021 12:03:53 +0000
Message-ID: <121895.rc627356461@nixpkgs.nixlore.dev>
In-Reply-To: <121895.patch.9c152d48f997@nixpkgs.nixlore.dev>
References: <121895@nixpkgs.nixlore.dev> <121895.patch.9c152d48f997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121895#discussion_r627356461
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/6tunnel.nix b/nixos/modules/services/networking/6tunnel.nix
> @@ -0,0 +1,111 @@
> [...]
> +          ExecStart = ''
> +            ${pkgs._6tunnel}/bin/6tunnel -d ${toString tunnel.port} "${tunnel.remoteHost}" ${optionalString (tunnel.remotePort != null) (toString tunnel.remotePort)}
> +          '';
> +          Restart = "always";
> +          RuntimeMaxSec = mkIf (tunnel.restart != null) tunnel.restart;
> +
> +          # Hardening options, sorted by occurrence in https://www.freedesktop.org/software/systemd/man/systemd.exec.html
> +          ProtectProc = true;

```suggestion
          ProtectProc = "invisible";
```
