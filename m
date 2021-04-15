From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Thu, 15 Apr 2021 11:30:41 +0000
Message-ID: <119110.rc613988356@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc613667271@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc613667271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r613988356
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
> @@ -0,0 +1,431 @@
> [...]
> +          ln -sf ${configFile} /var/lib/peertube/config/production.json
> +        '';
> +        in "${preStartScript}";
> +        ExecStart = let startScript = pkgs.writeScript "peertube-start.sh" ''
> +          #!/bin/sh
> +          exec npm start
> +        '';
> +        in "${startScript}";

Fixed, changed to - `ExecStart = "${pkgs.nodejs-14_x}/bin/npm start";`
