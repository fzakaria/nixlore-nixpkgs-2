From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Mon, 09 Nov 2020 17:18:30 +0000
Message-ID: <103138.rc519983209@nixpkgs.nixlore.dev>
In-Reply-To: <103138.rc519452112@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.rc519452112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r519983209
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
> @@ -0,0 +1,135 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    users = {
> +      users."${cfg.user}" = {
> +        description = "Pleroma user";
> +        home = "/var/lib/pleroma";

> Only backing up all of /var/lib is currently an option, which will give you a lot of garbage in addition to the services you actually want, because every service throws their state files in /var/lib, even if /var/cache or /var/run is technically more correct.

Let's move back to this PR scope. Only uploads and static files will be stored in `/var/lib/pleroma`.

>  The fact that the "StateDirectory" is not meant to be configurable is another terrible idea if systemd fanboys forcing their unjustified opinions upon the world.

This is actually coming from Linux's FHS spec. You can learn more about it there: https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch05s08.html.

Feel free to use Andi's trick to store your data elsewhere.

This module won't store any state data in `/var/cache` nor in `/var/run`.
