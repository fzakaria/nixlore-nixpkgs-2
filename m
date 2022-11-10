From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: allow for empty/unmanaged configs
Date: Thu, 10 Nov 2022 10:59:42 +0000
Message-ID: <198691.rc1018957323@nixpkgs.nixlore.dev>
In-Reply-To: <198691.rc1018635282@nixpkgs.nixlore.dev>
References: <198691@nixpkgs.nixlore.dev> <198691.rc1018635282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198691#discussion_r1018957323
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -89,6 +89,9 @@ in
>          On start and if {option}`mutableSettings` is `true`,
>          these options are merged into the configuration file on start, taking
>          precedence over configuration changes made on the web interface.
> +
> +        Set this to `null` (default) for a non-declarative configuration without any
> +        nix-supplied default values.

I think that your suggestion is more clear, but I think it would make sense to make it explicit that attrsets have default values.


What do you think about this?
```suggestion
        Set this to `null` (default) for a non-declarative configuration without any
        Nix-supplied values. 
        Attribute sets are supplied with a default `schema_version`, `bind_host` and `bind_port`.
```
