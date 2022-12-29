From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: init at 1.12.0
Date: Thu, 29 Dec 2022 19:17:14 +0000
Message-ID: <208196.rc1059113640@nixpkgs.nixlore.dev>
In-Reply-To: <208196.rc1058928700@nixpkgs.nixlore.dev>
References: <208196@nixpkgs.nixlore.dev> <208196.rc1058928700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208196#discussion_r1059113640
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kasmweb.nix b/nixos/modules/services/web-apps/kasmweb.nix
> @@ -0,0 +1,342 @@
> [...]
> +    system.activationScripts.kasmweb-make-ready = let
> +      docker = config.virtualisation.oci-containers.backend;
> +      dockerBin = "${pkgs.${docker}}/bin/${docker}";
> +      api_hostname = "kasm_api";
> +      manager_hostname = "kasm_proxy";
> +      sed = "${pkgs.gnused}/bin/sed";
> +    in ''
> +      mkdir -p ${cfg.datastorePath}/log

This script should be somehow outsourced, living in a (say) `./make-ready.sh` file.

This way, you will need to create a subdir `services/web-apps/kasmweb/` and move `kasmweb.nix` inside it, optionally under the name `default.nix`.

The other thing to do is use `lib.substituteAll` in order to substitute the many string interpolations you did.

The next other thing is to make this `make-ready.sh` script a nix-shell script, declaring all these dependencies - openssl, docker, gnused...
