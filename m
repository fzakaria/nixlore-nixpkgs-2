From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pgadmin4: init
Date: Wed, 23 Feb 2022 16:54:09 +0000
Message-ID: <161521.rc813106033@nixpkgs.nixlore.dev>
In-Reply-To: <161521.rc813026709@nixpkgs.nixlore.dev>
References: <161521@nixpkgs.nixlore.dev> <161521.rc813026709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161521#discussion_r813106033
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin4.nix b/nixos/modules/services/admin/pgadmin4.nix
> @@ -0,0 +1,106 @@
> [...]
> +        (
> +          # Email address:
> +          echo ${escapeShellArg cfg.initialEmail}
> +          # Password:
> +          echo ${escapeShellArg cfg.initialPassword}
> +          # Retype password:
> +          echo ${escapeShellArg cfg.initialPassword}
> +        ) | ${pkg}/bin/pgadmin4-setup

Does it trigger when the user isn't root? I've added a user statement, so it runs under the user pgadmin.
