From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 17 Jan 2024 00:23:04 +0000
Message-ID: <257733.rc1454248459@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1454248459
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,235 @@
> [...]
> +        description = "A free and open source manga reader server that runs extensions built for Tachiyomi.";
> +
> +        wantedBy = [ "multi-user.target" ];
> +        wants = [ "network-online.target" ];
> +        after = [ "network-online.target" ];
> +
> +        environment = {
> +          TACHIDESK_SERVER_BASIC_AUTH_PASSWORD = lib.optionalString (cfg.config.basicAuth.enable) "${lib.fileContents cfg.config.basicAuth.passwordFile}";

This will result in IFD which is not allowed in nixpkgs, and it will also lead to the password being included in the nix store for anyone to see.

Alternative ways of doing it includes:

- Reading the contents of the file into the envvar during systemd's `Exec` phase (`serviceConfig.script` might be useful, [here's an example](https://github.com/NixOS/nixpkgs/blob/cec578e2b429bf59855063760d668cae355adb6d/nixos/modules/services/web-apps/nextcloud-notify_push.nix#L90)).
- Defining an `EnvironmentFile` option, and add it to the systemd unit. Add the name of the important envvars to the description of the option.
- Asking upstream to support reading files directly
