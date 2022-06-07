From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: Add schema_version
Date: Tue, 07 Jun 2022 16:12:36 +0000
Message-ID: <176701.rc891430962@nixpkgs.nixlore.dev>
In-Reply-To: <176701.rc891401250@nixpkgs.nixlore.dev>
References: <176701@nixpkgs.nixlore.dev> <176701.rc891401250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176701#discussion_r891430962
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

Regarding overwriting `schema_version` in a config: Note that I've added an explicit `schema_version = 0` to the tests, so that is working properly (for example, `dns.bind_host` was renamed to `dns.bind_hosts` in [v0.106.0](https://github.com/AdguardTeam/AdGuardHome/wiki/Configuration#configuration-file)).
