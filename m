From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 17 Jan 2024 20:10:56 +0000
Message-ID: <257733.rc1456421991@nixpkgs.nixlore.dev>
In-Reply-To: <257733.rc1454252571@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.rc1454252571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1456421991
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,235 @@
> [...]
> +            server.basicAuthEnabled = ${lib.boolToString cfg.config.basicAuth.enable}
> +          ''
> +
> +          (
> +            if cfg.config.basicAuth.enable then
> +              (if cfg.config.basicAuth.username == null || cfg.config.basicAuth.passwordFile == null then
> +                throw ''
> +                  [tachidesk-server]: the username and the password file cannot be null when the basic auth is enable

I didn't know this syntax but I like it: I will surely reuse this. It's done
