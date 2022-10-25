From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: Add schema_version
Date: Tue, 25 Oct 2022 15:01:22 +0000
Message-ID: <176701.rc1004607896@nixpkgs.nixlore.dev>
In-Reply-To: <176701.rc1004588580@nixpkgs.nixlore.dev>
References: <176701@nixpkgs.nixlore.dev> <176701.rc1004588580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176701#discussion_r1004607896
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -135,6 +149,10 @@ in {
> [...]
>  
> -    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
> +    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.settings.bind_port ];
> +  };
> +
> +  meta = {
> +    buildDocsInSandbox = false;
>    };

I'm not sure whether it makes sense here, as it's different to the typical use case of making the used package configurable.

We could obviously use
```nix
 defaultText = literalExpression "pkgs.adguardhome.schema_version";
```
but the result would be the literal string, not the value given there.

I would *prefer* to have the actual value (corresponding to the version at that point in time) in the manual/options search instead, which requires `buildDocsInSandbox = true;`. Otherwise, it would require the user to open up the derivation and look for the value.
