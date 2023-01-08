From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Sun, 08 Jan 2023 22:55:47 +0000
Message-ID: <208712.rc1064215904@nixpkgs.nixlore.dev>
In-Reply-To: <208712.patch.c281dd3e05b0@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev> <208712.patch.c281dd3e05b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#discussion_r1064215904
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
> @@ -0,0 +1,395 @@
> [...]
> +      {
> +        assertion = cfg.database.createLocally -> cfg.database.passwordFile == null;
> +        message = "services.cloudlog.database.passwordFile cannot be specified if services.cloudlog.database.createLocally is set to true.";
> +      }
> +    ];
> +
> +    services.phpfpm = {
> +      phpPackage = mkDefault pkgs.php81;

That is the default and should not be repeated because it will be forgotten when bumping php to 8.2
