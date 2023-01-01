From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: init at 1.12.0
Date: Sun, 01 Jan 2023 17:40:49 +0000
Message-ID: <208196.rc1059778949@nixpkgs.nixlore.dev>
In-Reply-To: <208196.rc1058928700@nixpkgs.nixlore.dev>
References: <208196@nixpkgs.nixlore.dev> <208196.rc1058928700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208196#discussion_r1059778949
X-GitHub-Login: s1341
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

I ended up making it into a systemd oneshot service. Let me know what you think...
