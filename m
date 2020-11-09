From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Mon, 09 Nov 2020 17:30:00 +0000
Message-ID: <103138.rc519990895@nixpkgs.nixlore.dev>
In-Reply-To: <103138.rc519452112@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.rc519452112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r519990895
X-GitHub-Login: kampka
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

I am well aware of the FHS, that is why I know that `static files and uploads` belong to `/srv` and not `/var/lib`, as also stated in the footnote on the page you linked. 
Also quoting the FHS for NixOS is quite ironic in itself I'd argue.

Again, moot point as this will neither convince anyone not should it.
