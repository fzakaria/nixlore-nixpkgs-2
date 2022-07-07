From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: Add schema_version
Date: Thu, 07 Jul 2022 22:02:35 +0000
Message-ID: <176701.rc916313585@nixpkgs.nixlore.dev>
In-Reply-To: <176701.rc891401250@nixpkgs.nixlore.dev>
References: <176701@nixpkgs.nixlore.dev> <176701.rc891401250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176701#discussion_r916313585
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

It is nearly a proper freeform option, but there are two externally defined options (`host` and `port`). As a result, the sequence of attrset-updates is:

 1. Default `schema_version`
 2. `baseConfig` (which uses the options `host` and `port` external to `settings`)
 3. Other changes due to `settings`.

But now that I think about it: It should be possible to simply drop `baseConfig`. That option is more or less a relic of `host` and `port` used in [the arguments of the service](https://github.com/NixOS/nixpkgs/commit/24b8c37281cf339d1fab1098dd700674ca3cb9e7#diff-ccdc8494496fa82e2c07274c6267d2339b7f5223c89a36762cd1c59e2deec32aL13-L14) instead of defining them in the settings.

That would break backwards compatibility due to removing two options (which is probably the right thing to do here).
