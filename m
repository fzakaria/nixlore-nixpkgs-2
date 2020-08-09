From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Sun, 09 Aug 2020 18:24:23 +0000
Message-ID: <93457.rc467613629@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc467498258@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc467498258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r467613629
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/apparmor.nix b/nixos/modules/security/apparmor.nix
> @@ -1,59 +1,190 @@
> [...]
> +      # Reloading instead of restarting enables to load new AppArmor profiles
> +      # without necessarily restarting all services which have Requires=apparmor.service
> +      # It works by:
> +      # - Adding or replacing into the kernel profiles enabled in cfg.policies
> +      #   (because AppArmor can do that without stopping the processes already confined).
> +      # - Removing from the kernel any profile whose name is not
> +      #   one of the names within the content of the profiles in cfg.policies.
> +      # - Killing the processes which are unconfined but now have a profile loaded

Also asking upstream: @stevebeattie @cboltz This procedure seems a bit unorthodox, what is your recommendation here?
