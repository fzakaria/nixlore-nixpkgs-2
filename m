From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kea: Allow specifying custom config file
Date: Wed, 23 Mar 2022 16:17:14 +0000
Message-ID: <163658.rc833463758@nixpkgs.nixlore.dev>
In-Reply-To: <163658.patch.799bda94db01@nixpkgs.nixlore.dev>
References: <163658@nixpkgs.nixlore.dev> <163658.patch.799bda94db01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163658#discussion_r833463758
X-GitHub-Login: mweinelt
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

I'm not happy with this function name and I'm having a tough time finding a better one. Maybe `chooseNotNull`or `selectNotNull` is closer to the truth?
