From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add matrix corporal
Date: Mon, 27 Jul 2020 01:28:09 +0000
Message-ID: <93777.rc460603455@nixpkgs.nixlore.dev>
In-Reply-To: <93777.rc460572980@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev> <93777.rc460572980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777#discussion_r460603455
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
> @@ -0,0 +1,33 @@
> +{ lib, pkgs, config, ... }:
> +let
> +  cfg = config.services.matrix-corporal;
> +in
> +{
> +  options.services.matrix-corporal = {

Make the option `type = with types; nullOr path;` and set `default = null;`. From here you add to the `systemd` service:
```
  systemd.services.matrix-corporal = {
    ...
    preStart = optionalString (cfg.authorizationBearerTokenFile) ''
      use jq to insert AuthorizationBearerToken: 'cat ${cfg.authorizationBearerTokenFile}' into a new copy of the file under /var/lib/matrix-corporal
    '';
  };
```

Or some variation of that.
