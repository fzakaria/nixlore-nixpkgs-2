From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tinc: rfc42 and tests
Date: Sun, 06 Dec 2020 15:42:07 +0000
Message-ID: <106073.rc537064160@nixpkgs.nixlore.dev>
In-Reply-To: <106073.patch.499e366d7b71@nixpkgs.nixlore.dev>
References: <106073@nixpkgs.nixlore.dev> <106073.patch.499e366d7b71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106073#discussion_r537064160
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tinc.nix b/nixos/modules/services/networking/tinc.nix
> @@ -118,8 +296,46 @@ in
> [...]
> +            hosts = mapAttrs
> +              (hostname: host: concatStringsSep
> +                "\n"
> +                [
> +                  (toTincConf host.settings)
> +                  (optionalString (host.publicKey != null) host.publicKey)
> +                ])
> +              config.hostSettings;

```suggestion
            hosts = mapAttrs
              (hostname: host: ''
                ${toTincConf host.settings}
                ${host.rsaPublicKey}
              '')
              config.hostSettings;
```
