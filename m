From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/etebase-server: replace customIni with more flexible settings
Date: Mon, 29 Mar 2021 18:08:13 +0000
Message-ID: <113918.rc603505868@nixpkgs.nixlore.dev>
In-Reply-To: <113918.patch.290fcdfea8ca@nixpkgs.nixlore.dev>
References: <113918@nixpkgs.nixlore.dev> <113918.patch.290fcdfea8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113918#discussion_r603505868
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
> @@ -8,31 +8,28 @@ let
> [...]
>    defaultUser = "etebase-server";
>  in
>  {
> +  imports = [
> +    (mkRemovedOptionModule
> +      [ "services" "etebase-server" "database" ]
> +      "Set the option `services.etebase-server.settings.database' instead.")
> +    (mkRenamedOptionModule

This doesn't work, right? `customIni` used to be of type `str`.
