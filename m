From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Fri, 13 Oct 2023 10:37:48 +0000
Message-ID: <260006.rc1358092110@nixpkgs.nixlore.dev>
In-Reply-To: <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1358092110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -898,10 +672,38 @@ in
> [...]
> +      reloadServices = [ "prosody.service" ];
> +    });
> +
> +    networking.firewall = optionalAttrs cfg.openFirewall {
> +      allowedTCPPorts =
> +        cfg.settings.c2s_ports ++
> +        cfg.settings.s2s_ports ++
> +        cfg.settings.https_ports

```suggestion
      allowedTCPPorts = cfg.settings.c2s_ports
        ++ cfg.settings.s2s_ports
        ++ cfg.settings.https_ports
```
nit
