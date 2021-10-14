From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/switch-to-configuration: Improve socket and timer handling, clean up, minor fixes, add test
Date: Thu, 14 Oct 2021 18:44:26 +0000
Message-ID: <141192.rc729250130@nixpkgs.nixlore.dev>
In-Reply-To: <141192.patch.4cdbb2d89169@nixpkgs.nixlore.dev>
References: <141192@nixpkgs.nixlore.dev> <141192.patch.4cdbb2d89169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141192#discussion_r729250130
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.pl b/nixos/modules/system/activation/switch-to-configuration.pl
> @@ -147,6 +150,87 @@ sub fingerprintUnit {
> [...]
> +                }
> +            }
> +            # Don't do the rest of this for socket-activated units
> +            # because we handled these above where we stop the unit.
> +            # Since only services can be socket-activated, the
> +            # following condition always evaluates to `true` for
> +            # non-service units.
> +            if (!$socketActivated) {

Maybe return here
