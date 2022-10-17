From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add cachix watch-store service
Date: Mon, 17 Oct 2022 16:01:42 +0000
Message-ID: <196417.rc997249300@nixpkgs.nixlore.dev>
In-Reply-To: <196417.rc997060709@nixpkgs.nixlore.dev>
References: <196417@nixpkgs.nixlore.dev> <196417.rc997060709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196417#discussion_r997249300
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/cachix-watch-store.nix b/nixos/modules/services/system/cachix-watch-store.nix
> @@ -0,0 +1,77 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        # we don't want to kill children processes as those are pushing packages
> +        KillMode = "process";
> +        Restart = "on-failure";
> +        DynamicUser = true;
> +        LoadCredential = [
> +          "config:${cfg.configFile}"

There's a space missing
