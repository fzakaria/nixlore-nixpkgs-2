From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/antennas: add service
Date: Sat, 25 Sep 2021 02:13:42 +0000
Message-ID: <139286.rc715975710@nixpkgs.nixlore.dev>
In-Reply-To: <139286.patch.9abd378c7e57@nixpkgs.nixlore.dev>
References: <139286@nixpkgs.nixlore.dev> <139286.patch.9abd378c7e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139286#discussion_r715975710
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/antennas.nix b/nixos/modules/services/networking/antennas.nix
> @@ -0,0 +1,80 @@
> [...]
> +      description = "Antennas HDHomeRun emulator for Tvheadend. ";
> +      wantedBy    = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +         ExecStart    = "${pkgs.antennas}/bin/antennas";
> +
> +        # Config
> +        Environment = [

`systemd.services.antennas.environment` is better because it allows overrides for people who know what they're doing, in my opinion.
