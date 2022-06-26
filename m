From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Sun, 26 Jun 2022 21:38:44 +0000
Message-ID: <175335.rc906873808@nixpkgs.nixlore.dev>
In-Reply-To: <175335.patch.69e1e00ebbdf@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.patch.69e1e00ebbdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r906873808
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/lokinet.nix b/nixos/modules/services/networking/lokinet.nix
> @@ -0,0 +1,161 @@
> [...]
> +
> +      preStart = ''
> +        ln -sf ${cfg.package}/share/bootstrap.signed ${cfg.dataDir}
> +        ln -sf ${configFile} ${cfg.dataDir}/lokinet.ini
> +      '';
> +
> +      serviceConfig = {
> +        User = "lokinet";

Seems like I can get rid of this, `DynamicUser` takes care of that.
```suggestion
```
