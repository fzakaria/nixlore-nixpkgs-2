From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11/display-managers: don't touch graphical-session.target in xsession-wrapper
Date: Tue, 11 Jul 2023 19:18:22 +0000
Message-ID: <233981.rc1260174323@nixpkgs.nixlore.dev>
In-Reply-To: <233981.patch.d26393d60cc4@nixpkgs.nixlore.dev>
References: <233981@nixpkgs.nixlore.dev> <233981.patch.d26393d60cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233981#discussion_r1260174323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -27,6 +27,30 @@ let
> [...]
> +          esac
> +        done
> +      )
> +
> +      if [ -z "$session_is_systemd_aware" ]; then
> +        /run/current-system/systemd/bin/systemctl --user ${action} nixos-fake-graphical-session.target
> +      fi
> +  '';

Wouldn't it be more nixos like if this was an option and sessions know to support it turn it off?
