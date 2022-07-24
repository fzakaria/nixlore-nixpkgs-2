From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sun, 24 Jul 2022 14:58:25 +0000
Message-ID: <181963.rc928270960@nixpkgs.nixlore.dev>
In-Reply-To: <181963.patch.f3e0e5b9930e@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.patch.f3e0e5b9930e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r928270960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/blesh/default.nix b/pkgs/shells/bash/blesh/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    function ble/base/package:nix/update {
> +      if ! nix-env --query ble.sh >/dev/null 2>&1; then
> +        echo "Upgrade nix and rebuild the system to update ble.sh" >/dev/stderr
> +        return 1
> +      fi
> +      nix-env --upgrade --attr nixpkgs.blesh
> +    }
> +    SCRIPT

We shouldn't do this. Normal packages should not be aware of how they are installed and have a self updater. There are tools like nixos-rebuild, home-manager, etc to handle this.
