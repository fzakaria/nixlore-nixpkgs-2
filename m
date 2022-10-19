From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleirc, nixos/teleirc: init
Date: Wed, 19 Oct 2022 08:51:32 +0000
Message-ID: <150771.rc999142816@nixpkgs.nixlore.dev>
In-Reply-To: <150771.patch.b2041b00c405@nixpkgs.nixlore.dev>
References: <150771@nixpkgs.nixlore.dev> <150771.patch.b2041b00c405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150771#discussion_r999142816
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleirc.nix b/nixos/modules/services/networking/teleirc.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +  # Implementation
> +  config = mkIf (cfg.bridges != {}) {
> +    users.users.teleirc = {
> +      description = "TeleIRC service user";
> +      isSystemUser = true;
> +      group = "teleirc";
> +    };

note to self: use DynamicUser
