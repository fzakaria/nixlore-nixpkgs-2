From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Wed, 09 Dec 2020 02:45:58 +0000
Message-ID: <105739.rc538963234@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc535166155@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc535166155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r538963234
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -0,0 +1,129 @@
> [...]
> +      systemPackages = [ cfg.package ];
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${dataDir}' - nomad nomad - -"
> +    ];
> +
> +    systemd.services.nomad = {

Are you familiar with the `systemd.packages` option used to directly include upstream unit files?
