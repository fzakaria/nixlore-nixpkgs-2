From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzbhydra2: init at 3.8.0
Date: Wed, 07 Oct 2020 14:23:57 +0000
Message-ID: <99559.rc501055043@nixpkgs.nixlore.dev>
In-Reply-To: <99559.rc499256940@nixpkgs.nixlore.dev>
References: <99559@nixpkgs.nixlore.dev> <99559.rc499256940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99559#discussion_r501055043
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nzbhydra2.nix b/nixos/modules/services/misc/nzbhydra2.nix
> @@ -0,0 +1,79 @@
> [...]
> +      [ "d '${cfg.dataDir}' 0700 ${cfg.user} ${cfg.group} - -" ];
> +
> +    systemd.services.nzbhydra2 = {
> +      description = "NZBHydra2";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {

Thanks. I've applied the suggested starting point from that article
