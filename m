From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jigasi: init at 1.1-311-g3de47d0 + module
Date: Tue, 23 Aug 2022 14:15:22 +0000
Message-ID: <137003.rc952686439@nixpkgs.nixlore.dev>
In-Reply-To: <137003.patch.c84f3a33b4cb@nixpkgs.nixlore.dev>
References: <137003@nixpkgs.nixlore.dev> <137003.patch.c84f3a33b4cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137003#discussion_r952686439
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jigasi.nix b/nixos/modules/services/networking/jigasi.nix
> @@ -0,0 +1,237 @@
> [...]
> +    users.groups.jitsi-meet = {};
> +
> +    systemd.services.jigasi = let
> +      jigasiProps = {
> +        "-Dnet.java.sip.communicator.SC_HOME_DIR_LOCATION" = "${stateDir}";
> +        "-Dnet.java.sip.communicator.SC_HOME_DIR_NAME" = "${homeDirName}";
> +        "-Djava.util.logging.config.file" = "${pkgs.jigasi}/etc/jitsi/jigasi/logging.properties";
> +      };

I got the `services.jigasi.config` option to work by adding one line here to create a variable containing those configs and a second line at the end of the service preStart script to append those configs to the end of the jigasi sip-communicator.properties file: https://github.com/cleeyv/nixpkgs/commit/d5b7e139529ebf8bc5c66babef855b976959d0e8
```suggestion
      };
      extraConfigs = concatStringsSep "\n" (mapAttrsToList (k: v: "${k}=${v}") cfg.config);
```
