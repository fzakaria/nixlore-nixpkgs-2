From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hledger-web: add stateDir, use own user, fix ExecStart
Date: Fri, 19 Mar 2021 19:16:41 +0000
Message-ID: <116107.rc597920289@nixpkgs.nixlore.dev>
In-Reply-To: <116107.rc597254210@nixpkgs.nixlore.dev>
References: <116107@nixpkgs.nixlore.dev> <116107.rc597254210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116107#discussion_r597920289
X-GitHub-Login: aanderse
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

Generally speaking, we conditionally provision system users and groups, pending that the sysadmin has not deviated from default values, like this:
https://github.com/NixOS/nixpkgs/blob/1f77a4c8c74bbe896053994836790aa9bf6dc5ba/nixos/modules/services/audio/mpd.nix#L267-L279

Doing the same for state directories is my preferred method:
https://github.com/NixOS/nixpkgs/blob/1f77a4c8c74bbe896053994836790aa9bf6dc5ba/nixos/modules/services/audio/mpd.nix#L255-L257

---
**If I were to have a concrete suggestion it would be to apply [this commit](https://github.com/NixOS/nixpkgs/commit/b2d928b7374221612c7071c4b17f93a23daa1830) to the PR. It is backwards compatible for all existing users, and clearly documents the expectations of the sysadmin if they deviate from the default value.**
