From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Thu, 03 Dec 2020 12:03:10 +0000
Message-ID: <105739.rc535166155@nixpkgs.nixlore.dev>
In-Reply-To: <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.patch.1f8d0d771c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r535166155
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

I see a fair bit of drift between your unit and the one [provided by upstream](https://github.com/hashicorp/nomad/blob/9a36ebe2289ceed706bc5dc97472c4e697a9df13/dist/systemd/nomad.service). Any chance you would be interested in utilizing the upstream unit?

I notice upstream only runs as `root`. Is it possible to effectively run this service without `root` privileges, utilizing capabilities instead?
