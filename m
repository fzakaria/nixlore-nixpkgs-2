From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Sat, 07 Jan 2023 20:14:43 +0000
Message-ID: <209192.rc1064042616@nixpkgs.nixlore.dev>
In-Reply-To: <209192.patch.c0d9f21f50a9@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.patch.c0d9f21f50a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1064042616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/cockpit.nix b/nixos/modules/services/monitoring/cockpit.nix
> @@ -0,0 +1,225 @@
> [...]
> +      restartIfChanged = true;
> +      path = with pkgs; [ coreutils cfg.package ];
> +      requires = [ "cockpit.socket" "cockpit-wsinstance-http.socket" "cockpit-wsinstance-https-factory.socket" ];
> +      after = [ "cockpit-wsinstance-http.socket" "cockpit-wsinstance-https-factory.socket" ];
> +      environment = {
> +        G_MESSAGES_DEBUG = "cockpit-ws,cockpit-bridge";
> +        # upstream says that systemd ≥ 241 sets this automatically
> +        # RUNTIME_DIRECTORY = "/run/cockpit/tls";

We have 252.1 so the comment can be removed if itworks
