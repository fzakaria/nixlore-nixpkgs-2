From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: add system.nixos.distroName and system.nixos.distroId options
Date: Sat, 14 Jan 2023 21:03:21 +0000
Message-ID: <206655.rc1070419287@nixpkgs.nixlore.dev>
In-Reply-To: <206655.patch.d3528cdc3dbe@nixpkgs.nixlore.dev>
References: <206655@nixpkgs.nixlore.dev> <206655.patch.d3528cdc3dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206655#discussion_r1070419287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -16,18 +16,18 @@ let
> [...]
> -    HOME_URL = "https://nixos.org/";
> -    DOCUMENTATION_URL = "https://nixos.org/learn.html";
> -    SUPPORT_URL = "https://nixos.org/community.html";
> -    BUG_REPORT_URL = "https://github.com/NixOS/nixpkgs/issues";
> +    HOME_URL = if cfg.distroId == "nixos" then "https://nixos.org/" else "";
> +    DOCUMENTATION_URL = if cfg.distroId == "nixos" then "https://nixos.org/learn.html" else "";
> +    SUPPORT_URL = if cfg.distroId == "nixos" then "https://nixos.org/community.html" else "";
> +    BUG_REPORT_URL = if cfg.distroId == "nixos" then "https://github.com/NixOS/nixpkgs/issues" else "";

This would be cleaner with lib.optionalString
