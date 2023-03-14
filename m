From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos: public evalSystemConfiguration interface
Date: Tue, 14 Mar 2023 03:50:49 +0000
Message-ID: <221109.rc1134898198@nixpkgs.nixlore.dev>
In-Reply-To: <221109.patch.323f9ffa6e62@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev> <221109.patch.323f9ffa6e62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109#discussion_r1134898198
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/eval-config.nix b/nixos/lib/eval-config.nix
> @@ -19,7 +19,7 @@ evalConfigArgs@
>  , # !!! what do we gain by making this configurable?
>    #     we can add modules that are included in specialisations, regardless
>    #     of inheritParentConfig.
> -  baseModules ? import ../modules/module-list.nix
> +  baseModules ? (import ./default.nix { inherit lib; }).baseModules

This can be considered a public and stable interface. Hence explicitly dogfooding it here.
