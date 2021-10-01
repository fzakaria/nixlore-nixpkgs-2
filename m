From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: add networking.includeFQDNAndHostnameEntries
Date: Fri, 01 Oct 2021 14:08:26 +0000
Message-ID: <140153.rc720279639@nixpkgs.nixlore.dev>
In-Reply-To: <140153.patch.431ff2cdcd54@nixpkgs.nixlore.dev>
References: <140153@nixpkgs.nixlore.dev> <140153.patch.431ff2cdcd54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140153#discussion_r720279639
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -159,11 +175,11 @@ in
>        hostnames = # Note: The FQDN (canonical hostname) has to come first:
>          optional (cfg.hostName != "" && cfg.domain != null) "${cfg.hostName}.${cfg.domain}"
>          ++ optional (cfg.hostName != "") cfg.hostName; # Then the hostname (without the domain)
> -    in {
> +    in optionalAttrs cfg.addFQDNAndHostnameEntries ({

```suggestion
    in optionalAttrs cfg.includeFQDNAndHostnameEntries ({
```

Here too :)
