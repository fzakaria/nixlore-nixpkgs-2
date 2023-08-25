From: "sinanmohd" <sinanmohd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/seatd: init
Date: Fri, 25 Aug 2023 13:56:45 +0000
Message-ID: <251162.rc1305696406@nixpkgs.nixlore.dev>
In-Reply-To: <251162.rc1305675224@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev> <251162.rc1305675224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162#discussion_r1305696406
X-GitHub-Login: sinanmohd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/seatd.nix b/nixos/modules/services/desktops/seatd.nix
> @@ -0,0 +1,49 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      stopIfChanged = false;
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${pkgs.seatd.bin}/bin/seatd -u ${cfg.user} -g ${cfg.group} -l ${cfg.logLevel}";
> +        RestartSec = 1;
> +        Restart = "always";

no worries. only the specified user/group will have access to the socket created by the daemon, the daemon it self should be run as root
