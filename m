From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Sun, 09 Aug 2020 04:03:54 +0000
Message-ID: <93457.rc467533021@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc467498258@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc467498258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r467533021
X-GitHub-Login: 8573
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

I suppose killing the unconfined confinable processes by default poses a certain risk of causing people who casually enable AppArmor (without looking at all of the module's options) and get their processes killed unexpectedly to forsake AppArmor with an unnecessarily poor opinion of it.  As a compromise, I propose that `killUnconfinedConfinables` be disabled by default but the main `security.apparmor.enable` option's documentation recommend enabling it.
