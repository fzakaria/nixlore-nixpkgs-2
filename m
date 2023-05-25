From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/librenms: init at 23.9.1
Date: Thu, 25 May 2023 21:44:14 +0000
Message-ID: <233991.rc1206033131@nixpkgs.nixlore.dev>
In-Reply-To: <233991.patch.fb4ea32e60ef@nixpkgs.nixlore.dev>
References: <233991@nixpkgs.nixlore.dev> <233991.patch.fb4ea32e60ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233991#discussion_r1206033131
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
> @@ -0,0 +1,673 @@
> [...]
> +        fi
> +
> +        # migrate db
> +        ${phpPackage}/bin/php ${package}/includes/sql-schema/update.php
> +      '';
> +    };
> +
> +    programs.mtr.enable = true;

is this required? because you reference `pkgs.mtr` in the config it is likely going to use that instead of the suid wrapper created by this
