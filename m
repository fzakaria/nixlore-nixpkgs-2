From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Fri, 24 Dec 2021 12:07:19 +0000
Message-ID: <124506.rc774995235@nixpkgs.nixlore.dev>
In-Reply-To: <124506.rc646555752@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.rc646555752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r774995235
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -0,0 +1,186 @@
> [...]
> +          in
> +            nameValuePair daemon ({
> +              wantedBy = [ "multi-user.target" ];
> +              restartTriggers = [ (configFile service) ];
> +
> +              serviceConfig = {
> +                Type = "forking";
> +                PIDFile = "/run/frr/${daemon}.pid";

To clarify:

- I don't think using their frrinit.sh init script is a good idea.
- Since multiple units use the RuntimeDirectory it's probably a good idea to set it up with systemd-tmpfiles
