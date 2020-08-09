From: "cboltz" <cboltz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Sun, 09 Aug 2020 21:54:02 +0000
Message-ID: <93457.rc467633069@nixpkgs.nixlore.dev>
In-Reply-To: <93457.rc467498258@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev> <93457.rc467498258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#discussion_r467633069
X-GitHub-Login: cboltz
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

It's indeed a bit unorthodox ;-)

I'm not familiar with NixOS, which makes recommending something a bit difficult. Please read the following lines with a grain of salt.

My recommendation not to use `aa-teardown` (and therefore not unloading any profiles) in my other comment is probably the most important part, because it will avoid that processes become accidently unconfined if someone runs `systemctl restart apparmor`.

That will however still leave the case of newly added profiles for already running processes, where killing/restarting the process is the only way to get them confined. Killing them by default is a secure way, but I'm not sure if the users will like it ;-)
