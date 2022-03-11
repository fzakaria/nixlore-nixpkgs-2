From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kea: Allow specifying custom config file
Date: Fri, 11 Mar 2022 11:40:59 +0000
Message-ID: <163658.rc824636640@nixpkgs.nixlore.dev>
In-Reply-To: <163658.rc824567936@nixpkgs.nixlore.dev>
References: <163658@nixpkgs.nixlore.dev> <163658.rc824567936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163658#discussion_r824636640
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
> @@ -9,20 +9,26 @@ with lib;
> [...]
>  
> +  xor = x: y: (!x && y) || (x && !y);
>    format = pkgs.formats.json {};
>  
> -  ctrlAgentConfig = format.generate "kea-ctrl-agent.conf" {
> +  choose = x: y: if x != null then x else y;
> +
> +  ctrlAgentConfig = choose cfg.ctrl-agent.configFile (format.generate "kea-ctrl-agent.conf" {

Not quite. `or` only helps if the attribute was not found, not if it exists but is null.
