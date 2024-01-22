From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/quassel: refactor quassel service
Date: Mon, 22 Jan 2024 03:42:47 +0000
Message-ID: <259357.rc1461321952@nixpkgs.nixlore.dev>
In-Reply-To: <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
References: <259357@nixpkgs.nixlore.dev> <259357.patch.984d97c16f0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259357#discussion_r1461321952
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/quassel.nix b/nixos/modules/services/networking/quassel.nix
> @@ -6,134 +6,498 @@ let
> [...]
> -            "--configdir=${cfg.dataDir}"
> -          ] ++ optional cfg.requireSSL "--require-ssl"
> -            ++ optional (cfg.certificateFile != null) "--ssl-cert=${cfg.certificateFile}");
> -          User = user;
> -        };
> -      };
> +          {
> +            ExecStart = (concatStringsSep " " ([

Maybe this could be simplified a bit with `lib.cli.toGNUCommandLineShell`?

```nix
ExecStart = "${quassel}/bin/quasselcore"
  + (lib.cli.toGNUCommandLineShell { } ({
		listen = concatStringsSep "," cfg.settings.listen;
		inherit (cfg.settings) port;
    configdir = cfg.settings.dataDir;
		loglevel = cfg.settings.logLevel;
		config-from-environment = cfg.settings.useDeclarativeConfig;
    require-ssl = cfg.settings.ssl.required;
		ssl-cert = mkIf (cfg.settings.ssl.certFile != null) "%d/certfile";
		ssl-key = mkIf (cfg.settings.ssl.keyFile != null) "%d/keyfile";
	} // (optionalAttrs cfg.settings.ident.enable {
    ident-daemon = true;
    ident-listen = concatStringsSep "," cfg.settings.ident.listen;
    ident-port = cfg.settings.ident.port;
	}) // (optionalAttrs cfg.settings.oidentd.enable {
    oidentd = true;
    oidentd-conffile = cfg.settings.ident.listen;
	}) // (optionalAttrs cfg.settings.metrics.enable {
	  metrics-daemon = true;
    metrics-listen = concatStringsSep "," cfg.settings.metrics.listen;
    metrics-port= cfg.settings.metrics.port;
	})));
```
