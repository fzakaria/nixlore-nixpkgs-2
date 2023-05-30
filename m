From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] acme-dns: init at 1.0; nixos/acme-dns: init; nixos/acme-dns: init
Date: Tue, 30 May 2023 00:48:58 +0000
Message-ID: <234207.rc1209610674@nixpkgs.nixlore.dev>
In-Reply-To: <234207.patch.d0af39521bf9@nixpkgs.nixlore.dev>
References: <234207@nixpkgs.nixlore.dev> <234207.patch.d0af39521bf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234207#discussion_r1209610674
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/acme-dns.nix b/nixos/modules/services/networking/acme-dns.nix
> @@ -0,0 +1,153 @@
> [...]
> +              type = types.port;
> +              description = mdDoc "Listen port for the HTTP API.";
> +              default = 8080;
> +              # acme-dns expects this value to be a string
> +              apply = toString;
> +            };
> +
> +            disable_registration = mkEnableOption (mdDoc "HTTP registration endpoint");

Just a small nit: This is going to have the description: "Whether to enable HTTP registration endpoint." which would be confusing for a disable option.
