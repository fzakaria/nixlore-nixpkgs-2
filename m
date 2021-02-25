From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nebula: add basic module
Date: Thu, 25 Feb 2021 16:15:14 +0000
Message-ID: <111518.rc582967522@nixpkgs.nixlore.dev>
In-Reply-To: <111518.rc573382300@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev> <111518.rc573382300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518#discussion_r582967522
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -0,0 +1,187 @@
> [...]
> +
> +      # Create the service user and its group.
> +      users.users."nebula" = {
> +        name = "nebula";
> +        group = "nebula";
> +        description = "Nebula service user";
> +        isSystemUser = true;
> +        packages = [ cfg.package ];

I had done this so that you could `su` to the nebula user and do the manual cert setup there, but in the interest of being non-opinionated this should probably be something the user configures themselves.
