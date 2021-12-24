From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Fri, 24 Dec 2021 12:55:26 +0000
Message-ID: <124506.rc775007054@nixpkgs.nixlore.dev>
In-Reply-To: <124506.rc646555752@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.rc646555752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r775007054
X-GitHub-Login: aanderse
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

Or `RuntimeDirectoryPreserve`.
