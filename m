From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headscale: make module conform with rfc42 and upstream (0.17.1) config.
Date: Thu, 01 Dec 2022 17:20:09 +0000
Message-ID: <203938.rc1037379859@nixpkgs.nixlore.dev>
In-Reply-To: <203938.patch.571780384a43@nixpkgs.nixlore.dev>
References: <203938@nixpkgs.nixlore.dev> <203938.patch.571780384a43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203938#discussion_r1037379859
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -78,337 +72,328 @@ in
> [...]
> -
>    };
> -  config = mkIf cfg.enable {
>  
> +  imports = [
> +    # TODO address + port = listen_addr
> +    (mkRenamedOptionModule [ "services" "headscale" "serverUrl" ] [ "services" "headscale" "settings" "server_url" ])
> +    (mkRenamedOptionModule [ "services" "headscale" "privateKeyFile" ] [ "services" "headscale" "settings" "private_key_file" ])

```suggestion
    (mkRenamedOptionModule [ "services" "headscale" "privateKeyFile" ] [ "services" "headscale" "settings" "private_key_path" ])
```
