From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Tue, 25 Apr 2023 14:30:05 +0000
Message-ID: <220616.rc1176606478@nixpkgs.nixlore.dev>
In-Reply-To: <220616.patch.daaec93c08fd@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev> <220616.patch.daaec93c08fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#discussion_r1176606478
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,50 @@
> [...]
> +      };
> +
> +      tmpfiles.rules = [
> +        "d /run/nordvpn 0770 root nordvpn"
> +      ];
> +    };
> +
> +    system.activationScripts.nordvpn = ''

1. This shouldn't be an activation script but instead run through `ExecStartPre` in the service definition.
2. `/var/lib/nordvpn` should be created using `StateDirectory`.
3. This is the 3rd place you are creating `/run/nordvpn`
4. I'm assuming that you are getting a lot of connection definition files from pkgs.nordvpn/var/lib/nordvpn, but you are not handling changes to those files from upstream.
