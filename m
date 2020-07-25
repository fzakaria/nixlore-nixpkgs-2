From: "numkem" <numkem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/espanso: init module
Date: Sat, 25 Jul 2020 00:52:03 +0000
Message-ID: <93483.rc460343101@nixpkgs.nixlore.dev>
In-Reply-To: <93483.rc456967755@nixpkgs.nixlore.dev>
References: <93483@nixpkgs.nixlore.dev> <93483.rc456967755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93483#discussion_r460343101
X-GitHub-Login: numkem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/espanso.nix b/nixos/modules/services/desktops/espanso.nix
> @@ -0,0 +1,40 @@
> [...]
> +      enable = true;
> +      description = "Espanso daemon";
> +      path = with pkgs; [ cfg.package libnotify xclip ];
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/espanso daemon";
> +        Restart = "on-failure";
> +      };
> +      wantedBy = [ "default.target" ];

Adding it seems to be starting it too early in the process, which makes espanso error out with `espanso[5371]: Invalid M`.
