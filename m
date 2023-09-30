From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests hostname fix
Date: Sat, 30 Sep 2023 14:28:53 +0000
Message-ID: <258199.rc1341968429@nixpkgs.nixlore.dev>
In-Reply-To: <258199.patch.976423b42ca3@nixpkgs.nixlore.dev>
References: <258199@nixpkgs.nixlore.dev> <258199.patch.976423b42ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258199#discussion_r1341968429
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
> @@ -39,9 +38,13 @@ let
> [...]
> +        # This is returned by net tools (hostname, domainname) when domain is missing
> +        emptyDomainNamePlaceholder="(none)"
> +
>          # The FQDN, domain name, and hostname detection should work as expected:
> -        assert "${fqdn}" == machine.succeed("hostname --fqdn").strip()
> -        assert "${optionalString (domain != null) domain}" == machine.succeed("dnsdomainname").strip()
> +        assert "${hostName}" == machine.succeed("hostname").strip()
> +        assert "${optionalString (domain != null) domain}" == machine.succeed("domainname").replace(emptyDomainNamePlaceholder, "").strip()

This took me a few seconds to understand. Better to do less indirections:

```suggestion
        domain = "${if (domain == null) then "(none)" else domain}"
        assert machine.succeed("domainname").strip() == domain
```
