From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dotd: add option to emulate behavior of .d folders
Date: Mon, 31 Oct 2022 23:05:26 +0000
Message-ID: <198317.rc1009943153@nixpkgs.nixlore.dev>
In-Reply-To: <198317.patch.60c696e31b14@nixpkgs.nixlore.dev>
References: <198317@nixpkgs.nixlore.dev> <198317.patch.60c696e31b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198317#discussion_r1009943153
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/dotd.nix b/nixos/modules/config/dotd.nix
> @@ -0,0 +1,66 @@
> [...]
> +        "d \"${key}.d\" 0755 root root" # create the .d folder but don't clean it periodically
> +      ];
> +      paths."dotd-${normalizedKey}-watcher" = {
> +        inherit (item) enable;
> +        wantedBy = [ "default.target" ];
> +        pathConfig = {
> +          PathChanged = "${key}.d";
> +        };

Why not trigger the `dotd-${normalizedKey}` service by setting `pathConfig.Unit` here?

An example: https://www.redhat.com/sysadmin/introduction-path-units
