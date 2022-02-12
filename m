From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] matomo: 4.5.0 -> 4.7.1, module improvements
Date: Sat, 12 Feb 2022 21:57:27 +0000
Message-ID: <159509.rc805208874@nixpkgs.nixlore.dev>
In-Reply-To: <159509.patch.d9b16d96f711@nixpkgs.nixlore.dev>
References: <159509@nixpkgs.nixlore.dev> <159509.patch.d9b16d96f711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159509#discussion_r805208874
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/matomo.nix b/nixos/modules/services/web-apps/matomo.nix
> @@ -113,13 +113,22 @@ in {
> [...]
> +          If enabled, then by default, the <option>serverName</option> is
> +          <literal>''${user}.''${config.networking.hostName}.''${config.networking.domain}</literal>,
> +          SSL is active, and certificates are acquired via ACME.
> +          If this is set to null (the default), no nginx virtualHost will be configured.
> +        '';
> +      };
> +
> +      mariaDB = mkOption {

Often times we wrap this behind a few options like `database.createLocally`, `database.name`, etc...

... if you're interested.
