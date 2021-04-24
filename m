From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 24 Apr 2021 02:58:16 +0000
Message-ID: <120440.rc619570883@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc619424922@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc619424922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r619570883
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
> @@ -84,9 +150,25 @@ in
> [...]
> +        ProtectControlGroups = true;
> +        NoNewPrivileges = true;
> +        ReadWritePaths = if
> +          hasAttrByPath [ "storage" "filesystem_folder" ] cfg.settings
> +        then
> +          [ cfg.settings.storage.filesystem_folder ]
> +        else
> +          [ "/var/lib/radicale/collections" ];

This is a list so shouldn't it merge by default? 🤔
