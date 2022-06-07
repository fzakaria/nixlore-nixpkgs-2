From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: Add schema_version
Date: Tue, 07 Jun 2022 15:45:52 +0000
Message-ID: <176701.rc891401250@nixpkgs.nixlore.dev>
In-Reply-To: <176701.patch.1526a1b04145@nixpkgs.nixlore.dev>
References: <176701@nixpkgs.nixlore.dev> <176701.patch.1526a1b04145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176701#discussion_r891401250
X-GitHub-Login: aanderse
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

Add this to `config.services.adguardhome.settings` instead?
```
config = mkIf cfg.enable {
  services.adguardhome.settings = pkgs.adguardhome.passthru.schema_version;
};
```

Some advanced users may want to override this with `lib.mkForce` and pin to a specific schema? If I'm completely off feel free to ignore this comment.

Also, is the `passthru` in `passthru.schema_version` actually required there? :thinking:
