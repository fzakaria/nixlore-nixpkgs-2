From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 17 Jan 2024 00:27:24 +0000
Message-ID: <257733.rc1454252571@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1454252571
X-GitHub-Login: h7x4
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

I think these kinds of warnings are better suited for `assertions`. They aren't directly related to the configuration as much as it is a prerequisite for being able to configure the service.

```nix
assertions = [{
  assertion = cfg.config.basicAuth.enable -> (cfg.config.basicAuth.username != null && cfg.config.basicAuth.passwordFile != null);
  message = ''
    [tachidesk-server]: the username and the password file cannot be null when the basic auth is enable
  '';
}];
```
