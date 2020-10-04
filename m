From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nzbhydra2: init at 3.8.0
Date: Sun, 04 Oct 2020 15:12:37 +0000
Message-ID: <99559.rc499256940@nixpkgs.nixlore.dev>
In-Reply-To: <99559.patch.feb63511c637@nixpkgs.nixlore.dev>
References: <99559@nixpkgs.nixlore.dev> <99559.patch.feb63511c637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99559#discussion_r499256940
X-GitHub-Login: aanderse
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

From the upstream website:
> Bugs may/do exist. Don't run it on the machine where the nuclear launch codes are stored.

I'm always a fan of hardening `systemd` services, at least minimally, so maybe we can add a few flags to this unit.

If you have no idea what I'm talking about [this](https://gist.github.com/ageis/f5595e59b1cddb1513d1b425a323db04) is a reasonable starting point.
