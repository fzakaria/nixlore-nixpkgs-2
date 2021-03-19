From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hledger-web: add stateDir, use own user, fix ExecStart
Date: Fri, 19 Mar 2021 08:59:25 +0000
Message-ID: <116107.rc597505859@nixpkgs.nixlore.dev>
In-Reply-To: <116107.rc597254210@nixpkgs.nixlore.dev>
References: <116107@nixpkgs.nixlore.dev> <116107.rc597254210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116107#discussion_r597505859
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hledger-web.nix b/nixos/modules/services/web-apps/hledger-web.nix
> @@ -50,28 +74,60 @@ in {
> [...]
>    config = mkIf cfg.enable {
> -    systemd.services.hledger-web = {
> +
> +    users.extraUsers.hledger = {
> +      name = "hledger";
> +      group = "hledger";
> +      home = cfg.stateDir;
> +      createHome = true;

What could be used as an alternative?
