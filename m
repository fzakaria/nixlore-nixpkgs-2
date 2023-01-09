From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Mon, 09 Jan 2023 20:31:58 +0000
Message-ID: <208712.rc1065080605@nixpkgs.nixlore.dev>
In-Reply-To: <208712.rc1064215660@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev> <208712.rc1064215660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#discussion_r1065080605
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
> @@ -0,0 +1,395 @@
> [...]
> +              ${mysql} ${cfg.database.name} < ${pkgs.cloudlog}/install/assets/install.sql
> +            fi
> +        '';
> +        };
> +        cloudlog-upload-lotw = {
> +          description = "Upload QSOs to LoTW if certs have been provided";
> +          enable = true;
> +          script = "${pkgs.curl}/bin/curl -s ${cfg.settings.base_url}/lotw/lotw_upload";

Agreed, but it's how the upstream project recommends they are run. Those endpoints are implemented by CodeIgniter controllers that as far as I can tell we can't access directly. Might be possible to create wrapper scripts around them, although that would likely be uglier.
