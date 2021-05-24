From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logiops init
Date: Mon, 24 May 2021 13:44:54 +0000
Message-ID: <124158.rc637955865@nixpkgs.nixlore.dev>
In-Reply-To: <124158.patch.15d7e69cf282@nixpkgs.nixlore.dev>
References: <124158@nixpkgs.nixlore.dev> <124158.patch.15d7e69cf282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124158#discussion_r637955865
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/logiops.nix b/nixos/modules/services/hardware/logiops.nix
> @@ -0,0 +1,139 @@
> [...]
> +    #     <link xlink:href="https://github.com/PixlOne/logiops/wiki/Configuration"/>
> +    #     for supported values.
> +    #   '';
> +    # };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.logiops = {

I think you should reuse the upstream `systemd` unit and then customize it. If you're not familiar how to do that please feel free to ask questions and I can go over in detail. From a high level you just add the package to `systemd.packages` and that will include any units in the resulting system. From there you can add customizations as needed. Be sure to keep the `wantedBy` directive because NixOS can't parse that out of upstream units.

You'll also want to patch the location of `/usr/bin/kill` in the upstream unit.
