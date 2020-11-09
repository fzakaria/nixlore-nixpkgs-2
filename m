From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Mon, 09 Nov 2020 15:53:51 +0000
Message-ID: <103138.rc519918502@nixpkgs.nixlore.dev>
In-Reply-To: <103138.rc519452112@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.rc519452112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r519918502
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

This PR is focussing on systemd. The state dir is not meant to be configurable. See `StateDirectory` in https://www.freedesktop.org/software/systemd/man/systemd.exec.html for more context.

I think pointing to the service state directory is a good default.

If you're worried about the default home value and really care about it, you can override that in your machine description conf using `mkForce`.
