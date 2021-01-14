From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 14 Jan 2021 12:52:04 +0000
Message-ID: <105739.rc557372599@nixpkgs.nixlore.dev>
In-Reply-To: <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r557372599
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -34,6 +34,18 @@ in
>            Configuration for Nomad. See the <link xlink:href="https://www.nomadproject.io/docs/configuration">documentation</link>
>            for supported values.
>          '';
> +        example = literalExample ''
> +          # A minimal config example:
> +          data_dir = "/var/lib/''${config.systemd.services.nomad.serviceConfig.StateDirectory}";

I think there's a slight chicken-egg problem here. If user configures `data_dir = "/my/nomad/data";` we'd still create `StateDirectory` not at that location. What should we do with that? Only set `StateDirectory` if the dirname of `data_dir` is `/var/lib`?
