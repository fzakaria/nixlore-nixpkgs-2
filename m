From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/home-assistant: harden systemd service
Date: Thu, 29 Apr 2021 11:47:06 +0000
Message-ID: <120526.rc622974003@nixpkgs.nixlore.dev>
In-Reply-To: <120526.rc621759497@nixpkgs.nixlore.dev>
References: <120526@nixpkgs.nixlore.dev> <120526.rc621759497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120526#discussion_r622974003
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -245,22 +245,71 @@ in {
> [...]
> +          # https://www.home-assistant.io/integrations/emulated_hue
> +          "CAP_NET_BIND_SERVICE"
> +        ] ++ lib.optionals (useComponent "nmap_tracker") [
> +          # https://www.home-assistant.io/integrations/nmap_tracker#linux-capabilities
> +          "CAP_NET_ADMIN"
> +          "CAP_NET_BIND_SERVICE"
> +          "CAP_NET_RAW"
> +        ]));

I gave the `nmap_tracker` a shot and it looks to be working like this.
