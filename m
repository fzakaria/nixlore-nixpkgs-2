From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/seatd: init
Date: Fri, 25 Aug 2023 13:38:50 +0000
Message-ID: <251162.rc1305675224@nixpkgs.nixlore.dev>
In-Reply-To: <251162.patch.e9e21be14888@nixpkgs.nixlore.dev>
References: <251162@nixpkgs.nixlore.dev> <251162.patch.e9e21be14888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251162#discussion_r1305675224
X-GitHub-Login: h7x4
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

Sorry to come up with even more changes now that you've already addressed my past comments, but I just realized that this service is being implicitly run as root. If that's the intended way of using the program, that's fine. But it would be nice to declare so in the systemd service. Maybe something like this?

```suggestion
        Restart = "always";
        User = cfg.user;
        Group = cfg.group;
```
