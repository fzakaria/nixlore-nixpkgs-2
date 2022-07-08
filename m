From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: Add schema_version
Date: Fri, 08 Jul 2022 18:12:27 +0000
Message-ID: <176701.rc917042061@nixpkgs.nixlore.dev>
In-Reply-To: <176701.rc891401250@nixpkgs.nixlore.dev>
References: <176701@nixpkgs.nixlore.dev> <176701.rc891401250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176701#discussion_r917042061
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -19,7 +19,9 @@ let
>  
>    configFile = pkgs.writeTextFile {
>      name = "AdGuardHome.yaml";
> -    text = builtins.toJSON (recursiveUpdate cfg.settings baseConfig);
> +    text = builtins.toJSON (recursiveUpdate ({
> +      schema_version = pkgs.adguardhome.passthru.schema_version;

I have translated `settings` to a proper freeform module, removing the need for any `recursiveUpdate` or similar composing technique.
