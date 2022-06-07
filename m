From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: Add schema_version
Date: Tue, 07 Jun 2022 16:07:23 +0000
Message-ID: <176701.rc891424066@nixpkgs.nixlore.dev>
In-Reply-To: <176701.rc891401250@nixpkgs.nixlore.dev>
References: <176701@nixpkgs.nixlore.dev> <176701.rc891401250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176701#discussion_r891424066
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

Regarding the settings: Right now, it is already **always** overwritten by explicitly stating `schema_version` inside `settings` (without the need to `mkForce`). 

I think that putting it in the default value (in the `mkOption` for `settings`) would get overwritten by any user-defined value (removing the default `schema_version` even if no other value is supplied).
Putting it in the implementation of the module, as you suggest, would hinder the possibility to overwrite it, I think. I've tried it, and with your approach it fails with:

```
$ nix-build . -A nixosTests.adguardhome
error: The option `services.adguardhome.settings.schema_version' has conflicting definition values:
       - In `/home/crtified/git/hub/nixpkgs/nixos/lib/build-vms.nix': 0
       - In `/home/crtified/git/hub/nixpkgs/nixos/modules/services/networking/adguardhome.nix': 12
(use '--show-trace' to show detailed location information)
```

Using an additional `lib.mkDefault` just swallows any additional user-supplied config, triggering the assertions:
```
$ nix-build . -A nixosTests.adguardhome
error:
       Failed assertions:
       - AdGuard setting dns.bind_host or dns.bind_hosts needs to be configured for a minimal working configuration
       - AdGuard setting dns.bootstrap_dns needs to be configured for a minimal working configuration
(use '--show-trace' to show detailed location information)
```


Regarding the `passthru`: You're right. It's not needed there, I've removed it.
