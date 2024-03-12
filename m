From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: use optionalString instead of 'then ""'
Date: Tue, 12 Mar 2024 01:06:58 +0000
Message-ID: <239624.rc1520654664@nixpkgs.nixlore.dev>
In-Reply-To: <239624.patch.f3719756b550@nixpkgs.nixlore.dev>
References: <239624@nixpkgs.nixlore.dev> <239624.patch.f3719756b550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239624#discussion_r1520654664
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
> @@ -32,17 +32,17 @@ let
> [...]
>      sendversion=${boolToString cfg.sendVersion}
>  
> -    ${if cfg.registerName     == "" then "" else "registerName="+cfg.registerName}
> -    ${if cfg.registerPassword == "" then "" else "registerPassword="+cfg.registerPassword}
> -    ${if cfg.registerUrl      == "" then "" else "registerUrl="+cfg.registerUrl}
> -    ${if cfg.registerHostname == "" then "" else "registerHostname="+cfg.registerHostname}
> +    ${optionalString (cfg.registerName != "") "registerName=${cfg.registerName}"}
> +    ${optionalString (cfg.registerPassword == "") "registerPassword=${cfg.registerPassword}"}

This mistake caused https://github.com/NixOS/nixpkgs/issues/294479, could you fix this?
