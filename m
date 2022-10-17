From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/garage: init
Date: Mon, 17 Oct 2022 09:57:22 +0000
Message-ID: <190181.rc996859061@nixpkgs.nixlore.dev>
In-Reply-To: <190181.patch.9b7dc6cb1c6b@nixpkgs.nixlore.dev>
References: <190181@nixpkgs.nixlore.dev> <190181.patch.9b7dc6cb1c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190181#discussion_r996859061
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -0,0 +1,84 @@
> [...]
> +      defaultText = literalExpression "pkgs.garage";
> +      type = types.package;
> +      description = lib.mdDoc "Garage package to use.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ (pkgs.writeScriptBin "garage-manage" ''#!${pkgs.runtimeShell}

Could use writeShellScriptBin
