From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kea: Allow specifying custom config file
Date: Sun, 03 Apr 2022 15:34:23 +0000
Message-ID: <163658.rc841239538@nixpkgs.nixlore.dev>
In-Reply-To: <163658.rc833463758@nixpkgs.nixlore.dev>
References: <163658@nixpkgs.nixlore.dev> <163658.rc833463758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163658#discussion_r841239538
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kea.nix b/nixos/modules/services/networking/kea.nix
> @@ -9,20 +9,26 @@ with lib;
>  let
>    cfg = config.services.kea;
>  
> +  xor = x: y: (!x && y) || (x && !y);
>    format = pkgs.formats.json {};
>  
> -  ctrlAgentConfig = format.generate "kea-ctrl-agent.conf" {
> +  choose = x: y: if x != null then x else y;

Fine, renamed.
