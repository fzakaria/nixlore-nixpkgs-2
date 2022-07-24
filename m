From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sun, 24 Jul 2022 15:04:54 +0000
Message-ID: <181963.rc928271854@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc928270960@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc928270960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r928271854
X-GitHub-Login: aiotter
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

I agree. I'll switch to always return 1 and just display a message to update it not via ble-update but Nix.
