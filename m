From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Wed, 23 Feb 2022 16:09:43 +0000
Message-ID: <161521.rc813060314@nixpkgs.nixlore.dev>
In-Reply-To: <161521.rc813031281@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev> <161521.rc813031281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#discussion_r813060314
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin4.nix b/nixos/modules/services/admin/pgadmin4.nix
> @@ -0,0 +1,106 @@
> [...]
> +        ) | ${pkg}/bin/pgadmin4-setup
> +      '';
> +
> +      serviceConfig = {
> +        User = "pgadmin4";
> +        DynamicUser = true;
> +        LogsDirectory = "pgadmin";
> +        StateDirectory = "pgadmin";

This here is so systemd auto-creates the directories. There's no way to specify a full path here, only the suffix. The user would be responsible for creating the custom directories.
