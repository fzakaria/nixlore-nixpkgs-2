From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: init at 1.12.0
Date: Thu, 29 Dec 2022 12:36:59 +0000
Message-ID: <208196.rc1058928700@nixpkgs.nixlore.dev>
In-Reply-To: <208196.r1232451068@nixpkgs.nixlore.dev>
References: <208196@nixpkgs.nixlore.dev> <208196.r1232451068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208196#discussion_r1058928700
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

This is a huge script - 233-120=113 lines of Bourne Shell embedded in a Nix file, with a truckload of interpolations.

Definitely this is very hacky, it should be a better way to write all of it.
