From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etebase-server: replace customIni with more flexible settings
Date: Sat, 27 Mar 2021 20:59:03 +0000
Message-ID: <113918.rc602791589@nixpkgs.nixlore.dev>
In-Reply-To: <113918.patch.290fcdfea8ca@nixpkgs.nixlore.dev>
References: <113918@nixpkgs.nixlore.dev> <113918.patch.290fcdfea8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113918#discussion_r602791589
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
> @@ -8,31 +8,28 @@ let
> [...]
> -  configIni = if cfg.customIni != null then cfg.customIni else defaultConfigIni;
> +  configIni = toString (iniFmt.generate "etebase-server.ini" cfg.settings);
>  
>    defaultUser = "etebase-server";
>  in
>  {
> +  imports = [
> +    (mkRemovedOptionModule

Use `mkRenamedOptionModule` instead if the value type stays compatible. I'd assume it is as it was just mapped to the ini as is in most cases?!
