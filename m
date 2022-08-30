From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Tue, 30 Aug 2022 16:07:10 +0000
Message-ID: <144455.rc958675257@nixpkgs.nixlore.dev>
In-Reply-To: <144455.patch.acf17b3b4b2d@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.patch.acf17b3b4b2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r958675257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
> @@ -0,0 +1,29 @@
> [...]
> +    system.activationScripts.twingate = stringAfter ["etc"] ''
> +      mkdir -p '/etc/twingate'
> +      cp -r -n ${pkgs.twingate}/etc/twingate/. /etc/twingate/
> +    '';
> +
> +    systemd.services.twingate.wantedBy = [ "multi-user.target" ];
> +  };
> +}

Missing final new line.
